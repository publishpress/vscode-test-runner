<?php

namespace PublishPress\Future\Tests\Sample;

use \lucatume\WPBrowser\TestCase\WPTestCase;

class SampleTest extends WPTestCase
{
    public function setUp(): void
    {
        parent::setUp();
    }

    public function tearDown(): void
    {
        parent::tearDown();
    }

    public function testSampleFunction()
    {
        // This is a sample test function
        $this->assertTrue(true);
    }

    public function testAnotherFunction()
    {
        // This is another sample test function
        $this->assertFalse(false);
    }
}
