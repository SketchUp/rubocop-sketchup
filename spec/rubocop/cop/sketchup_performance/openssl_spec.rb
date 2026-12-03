# frozen_string_literal: true

require 'spec_helper'

describe RuboCop::Cop::SketchupPerformance::OpenSSL, :config do

  it 'registers an offense for use of OpenSSL' do
    expect_offense(<<~RUBY)
      require "openssl"
      ^^^^^^^^^^^^^^^^^ Avoid use of OpenSSL within SketchUp due to severe performance issues.
    RUBY
  end

  it 'registers an offense for use of SecureRandom' do
    expect_offense(<<~RUBY)
      require "securerandom"
      ^^^^^^^^^^^^^^^^^^^^^^ Avoid use of OpenSSL within SketchUp due to severe performance issues.
    RUBY
  end

  it 'registers an offense for use of Net::HTTPS' do
    expect_offense(<<~RUBY)
      require "net/https"
      ^^^^^^^^^^^^^^^^^^^ Avoid use of OpenSSL within SketchUp due to severe performance issues.
    RUBY
  end

  it 'registers an offense for use of Net::HTTP' do
    expect_offense(<<~RUBY)
      require "net/http"
      ^^^^^^^^^^^^^^^^^^ Avoid use of OpenSSL within SketchUp due to severe performance issues.
    RUBY
  end

  it 'does not register an offense for other modules' do
    expect_no_offenses(<<~RUBY)
      require "json"
    RUBY
  end

  it 'does not register an offense for non-string literals' do
    expect_no_offenses(<<~RUBY)
      require filename
    RUBY
  end

  context 'when targeting SketchUp 2016' do
    let(:config) { sketchup_version_config('SketchUp 2016') }

    it 'registers an offense' do
      expect_offense(<<~RUBY)
        require "openssl"
        ^^^^^^^^^^^^^^^^^ Avoid use of OpenSSL within SketchUp due to severe performance issues.
      RUBY
    end
  end

  context 'when targeting SketchUp 2017 or newer' do
    let(:config) { sketchup_version_config('SketchUp 2017') }

    it 'does not register an offense' do
      expect_no_offenses(<<~RUBY)
        require "openssl"
      RUBY
    end
  end

end
