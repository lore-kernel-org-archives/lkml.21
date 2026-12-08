Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736172;
	b=wrz8jj1zFgKW7+6P2wP8zmg1Pfyvx7kBcO2/1ONqRoSQuUnxEYAXSUDssW354Am+GHXg
	 +5nEgnqFKgZ5+vIviCSvHlNiVX5nm7QExa4D1nFV7zaHdm8piOs1/8GXm2Imjf6rINCee
	 uURSD06dnL4q45MwGIEgBbbvJGB1VY8lWjn6LZ2n1EPbyUuj+ckgkOcWfN9hpEE9TqIMx
	 75JhR/bzci9mgb/+BmeNP6/mlyd6BQBZ3ehjHGZE+4hTX5UNeFqm1gz2JaZ2WAVetA5OK
	 ZqrQn+WzztVCPDUfXPHStqZPIwbDpdQMrkr1+tWqriiNPD9Fq6iw6mPbH2dcOTj2iBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Reply-To:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=MRLFo6kboSmLbdSF2b7f198k5abH5NQTo/DfWZ9AeM0=;
	b=PWQE6YFax2vkhLmVZUvZmz9FUq+sAbrhktah2c+IWdcqSC+DCz2R3L91ymhARQIa8R8k
	 PxsGYMlMThtw4gnovSvE5FcFdH4Q5hzia87NZ3EB6ct83Vt1XfTv3CDpcQ84Iffqv7Po9
	 37YeEOJQmw0/vTfRvRX7bXnSmVRvBcsIRJkTVK0QH5gwpqrRifRMrz+MeeL9c2eREThmr
	 5U2KdIBICPXDVYHKayfqu2BrxUtdvjS0zxMTAM5Tor+Rb00MkBQtHb3A7uAf6/5LdQnl8
	 aLuWVQXMZHrFl6b4BU6SCbNjKkxRzhKIl8Wvplv+678Xk5A16z4sZ9OXg7x8VZJyC4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=minyard.net;
	spf=pass smtp.mailfrom=minyard.net;
	dkim=pass header.d=minyard.net header.i=@minyard.net header.a=rsa-sha256 header.s=google header.b=WHsyxqpf;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CB03606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 13:22:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CB03606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=minyard.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=minyard.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=minyard.net header.i=@minyard.net header.a=rsa-sha256 header.s=google header.b=WHsyxqpf
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-71ad047710aso2645968eaf.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 05:22:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=minyard.net; s=google; t=1796736171; x=1797340971; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MRLFo6kboSmLbdSF2b7f198k5abH5NQTo/DfWZ9AeM0=;
        b=WHsyxqpfLlfT2aRJRVB8ihNWZehtiQ4AjVoIVT/C/w0XWHrfAmvsuMzRvldEslAmcT
         efS1reSCwpqsjAg7uF2mizM4wL9uAmEvqr70DMg1ZDv9Xys43FOb0E8YlTz7CJht0bcZ
         jv11xD2DngfcLbuGVGzO6Kwuaqp8fIf9uxcWtB7oY3qLXZkUU7DjBcp/JBjyjBM4Vqt+
         +bEX5TTp5++RQGWt11gzoh+1ldUKXG7l+9i+u7dFT55pEgbrENK1UVnxka5nDxoa/uwS
         kq+KnwHFqWJ+3ee2ADB2BUNMoqxjMbDm7sdBFWCUEFojjzjammK9t0iWV3DfLh5g6OTS
         oXXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736171; x=1797340971;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MRLFo6kboSmLbdSF2b7f198k5abH5NQTo/DfWZ9AeM0=;
        b=t+w6owMDRgXjT5CGNUYXwfT1g3k2GwJ5dpcqvoTrqWJwiT4WY/HsA7z0pUmF7I1qca
         VsfiyrhsbxD04VadQ5ujVQoh8pFCTaTT9rT2B6g4Sbv53dwatpxsopyrgVPxsmZmiOCj
         T0aHV9Q3GG81nMgPXwlTvcYQyY5PKNiVy8SLXVUHWx/JzQ/CSJbMzLRB2I321iVGy586
         qBlTCdHiUw8UCIhh3PR2DE8vWZyXJ8S6UPSA2yrm0WvFtyMPJe/hKlEp/rHjq/3IC7iO
         r0Ki3gZPHbxspIMUOzBrJeq1HOPPkxC10F6SvLzQr1cqy1tuFG7349NadpwTg4bm4G8e
         oPnA==
X-Forwarded-Encrypted: i=1; AL+hErG/AE5FL+DAQ1tU5zlJeHXSdn6YYyF3nU9lvTg9pmiqgH8/AulfpsVqnHde2u1bn6uChZVI87imacsoCAo=@vger.kernel.org
X-Gm-Message-State: APuU4Z85S+tIv6JRUBhffJGWu7Qmofda0ESimZm3rLClqKC7PWHde7l6
	qy17WHQVSKFlCgI3thR3P034UtCvSaoNMMxBANE35KvPA/oAoahtfASXL6BDNdV2Otk=
X-Gm-Gg: AZFdTZewFuyUnDwlQN5+9iExSHQy6BzfCLrbGEQ5FUyDmteZUTPb44BepAii01p0H+e
	pLeXHD3N4tyKqN9AS04Yb4dUyW8ce0UKmXPQm6uvEagjC8g0z6jn8bC9BX6hykBwrU+icSjl4Lx
	lR7QYrBVjzffhyrkHAJTLPjJ9HWpmXawer8OTGb/8oimJ1UpWsa7c8EJ+zswoZyLuxUc3NEAD1d
	mW+EHk8Nl8DgXH2Mx4TpuzH2euBnOmcbSohi6W1zvDjwbc5UjUd0sH8zMvHE4+WjhsaOjfiwF7D
	nGPE+oCxlVd+xtN1YDVRnOpsCgBZm0Yn9g0wt8wdaGwArwUvzJ59tha7gDgR7v8EhB4tOB7GrXx
	jI9CcW7IO8BF5UdYSyL9NMNDdUfDaYCIHxZ0sSYbq7wTWEG3qrec07xBkVAQsWP4Im2F3iMSSQw
	vJmCv+HYqWBsNfr+KYzJ6NvxZXAGNIcyicFK5++oS9u6RYKimu/gflUmc28DScaaI+tFzYqnZ7M
	CO8LeemQVlA5cCS/kJzth8WSaCw/zVbVvHJz3hQJoWlPjQ2zl1XQOa8pU2UIvl/eSSWLgSQZ57e
	6fx1pwPrqjpPPCafyv7wcLLucTc7YNb4fdSmF0vkxCD+9a6PQ060aQUT65AtQ3Xf4tG6OVPRKMi
	2/tt4fnl2nMe+NifWIcb2jgm1M/GmKfJU3N++MTb/Q09I+D8=
X-Received: by 2002:a05:6820:f006:b0:71a:f583:67e3 with SMTP id 006d021491bc7-71bf2086fccmr12105107eaf.36.1796736171263;
        Tue, 08 Dec 2026 05:22:51 -0800 (PST)
Received: from mail.minyard.net ([2001:470:b8f6:1b:795:7fd7:c521:d46f])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c20f45378sm1157969eaf.12.2026.12.08.05.22.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:22:50 -0800 (PST)
Date: Tue, 8 Dec 2026 07:22:40 -0600
From: Corey Minyard <corey@minyard.net>
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>,
	Chuong Tran <chuong@os.amperecomputing.com>,
	Quan Nguyen <quan@os.amperecomputing.com>
Cc: openipmi-developer@lists.sourceforge.net, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ipmi: ssif_bmc: Fix response loss on empty read polling
Message-ID: <axgEoCtyWRrknX_Y@mail.minyard.net>
Reply-To: corey@minyard.net
References: <20261208050852.1806859-1-jiangtianfeng@linux.alibaba.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208050852.1806859-1-jiangtianfeng@linux.alibaba.com>

On Tue, Dec 08, 2026 at 01:08:52PM +0800, Jiangtian Feng wrote:
> A host may start polling for a response before userspace has queued one.
> on_read_requested_event() currently enters SSIF_RES_SENDING even when
> response_in_progress is false. If userspace queues the response before the
> empty poll's STOP arrives, on_stop_event() mistakes that STOP for completion
> of the new response and calls complete_response(), dropping the response.
> Subsequent polling can then return no data for the rest of the host retry
> window.

This looks correct to me.  Adding the original authors for review, and adding
linux-kernel list.

This is in my queue for next release.

Thanks,

-corey

> 
> Only enter SSIF_RES_SENDING when a response is actually pending. Empty polls
> remain in SSIF_SMBUS_CMD, or enter SSIF_ABORTING if READ_PROCESSED is
> reported, so their STOP no longer completes an unrelated response queued by
> userspace in the meantime.
> 
> Add two KUnit regression tests for empty polls with and without
> READ_PROCESSED. Both verify that the response survives the delayed STOP,
> can be returned by the next poll, and completes normally. Without this
> change, both tests observe response_in_progress=false and response.len=0,
> and the next poll returns no data.
> 
> Fixes: dd2bc5cc9e25 ("ipmi: ssif_bmc: Add SSIF BMC driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
> ---
>  drivers/char/ipmi/ssif_bmc.c | 85 +++++++++++++++++++++++++++++++++++-
>  1 file changed, 84 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/char/ipmi/ssif_bmc.c b/drivers/char/ipmi/ssif_bmc.c
> index 545c9cb78ed1..11e0c53e8c8e 100644
> --- a/drivers/char/ipmi/ssif_bmc.c
> +++ b/drivers/char/ipmi/ssif_bmc.c
> @@ -634,7 +634,7 @@ static void on_read_requested_event(struct ssif_bmc_ctx *ssif_bmc, u8 *val)
>  
>  		if (ssif_bmc->aborting)
>  			ssif_bmc->state = SSIF_ABORTING;
> -		else
> +		else if (ssif_bmc->response_in_progress)
>  			ssif_bmc->state = SSIF_RES_SENDING;
>  	}
>  
> @@ -1233,6 +1233,87 @@ static void ssif_bmc_test_timeout_interrupt_allows_retry(struct kunit *test)
>  	KUNIT_EXPECT_EQ(test, ssif_bmc->request.payload[0], 0x22);
>  }
>  
> +static void
> +ssif_bmc_test_early_poll_response_race(struct kunit *test, bool read_processed)
> +{
> +	struct ssif_bmc_test_ctx *test_ctx = test->priv;
> +	struct ssif_bmc_ctx *ssif_bmc = &test_ctx->ssif_bmc;
> +	u8 value = 0xff;
> +
> +	ssif_bmc_test_singlepart_req(test);
> +	ssif_bmc->request_available = false;
> +	ssif_bmc->is_singlepart_read = true;
> +
> +	KUNIT_ASSERT_EQ(test,
> +			ssif_bmc_test_run_event(test_ctx, I2C_SLAVE_WRITE_REQUESTED,
> +						GET_8BIT_ADDR(test_ctx->client.addr)), -EBUSY);
> +	KUNIT_ASSERT_EQ(test,
> +			ssif_bmc_test_run_event(test_ctx, I2C_SLAVE_WRITE_RECEIVED,
> +						SSIF_IPMI_SINGLEPART_READ), -EBUSY);
> +	KUNIT_ASSERT_EQ(test,
> +			ssif_bmc_test_run_event_val(test_ctx, I2C_SLAVE_READ_REQUESTED,
> +						    &value), -EBUSY);
> +	KUNIT_ASSERT_EQ(test, value, 0);
> +	KUNIT_ASSERT_FALSE(test, ssif_bmc->response_in_progress);
> +
> +	if (read_processed) {
> +		value = 0xff;
> +		KUNIT_ASSERT_EQ(test,
> +				ssif_bmc_test_run_event_val(test_ctx,
> +							    I2C_SLAVE_READ_PROCESSED,
> +							    &value), -EBUSY);
> +		KUNIT_ASSERT_EQ(test, value, 0);
> +	}
> +
> +	/* The old poll is still active when userspace queues the new response. */
> +	timer_delete_sync(&ssif_bmc->response_timer);
> +	ssif_bmc->response_timer_inited = false;
> +	ssif_bmc->response.len = 1;
> +	ssif_bmc->response.payload[0] = 0x66;
> +	ssif_bmc->response_in_progress = true;
> +	ssif_bmc->busy = false;
> +
> +	KUNIT_ASSERT_EQ(test,
> +			ssif_bmc_test_run_event(test_ctx, I2C_SLAVE_STOP, 0), 0);
> +	KUNIT_EXPECT_EQ(test, ssif_bmc->state, SSIF_READY);
> +	KUNIT_EXPECT_FALSE(test, ssif_bmc->aborting);
> +	KUNIT_EXPECT_TRUE(test, ssif_bmc->response_in_progress);
> +	KUNIT_EXPECT_EQ(test, ssif_bmc->response.len, 1);
> +	KUNIT_EXPECT_EQ(test, ssif_bmc->response.payload[0], 0x66);
> +
> +	KUNIT_ASSERT_EQ(test,
> +			ssif_bmc_test_run_event(test_ctx, I2C_SLAVE_WRITE_REQUESTED,
> +						GET_8BIT_ADDR(test_ctx->client.addr)), 0);
> +	KUNIT_ASSERT_EQ(test,
> +			ssif_bmc_test_run_event(test_ctx, I2C_SLAVE_WRITE_RECEIVED,
> +						SSIF_IPMI_SINGLEPART_READ), 0);
> +	value = 0xff;
> +	KUNIT_ASSERT_EQ(test,
> +			ssif_bmc_test_run_event_val(test_ctx, I2C_SLAVE_READ_REQUESTED,
> +						    &value), 0);
> +	KUNIT_EXPECT_EQ(test, value, 1);
> +
> +	value = 0xff;
> +	KUNIT_ASSERT_EQ(test,
> +			ssif_bmc_test_run_event_val(test_ctx, I2C_SLAVE_READ_PROCESSED,
> +						    &value), 0);
> +	KUNIT_EXPECT_EQ(test, value, 0x66);
> +	KUNIT_ASSERT_EQ(test,
> +			ssif_bmc_test_run_event(test_ctx, I2C_SLAVE_STOP, 0), 0);
> +	KUNIT_EXPECT_FALSE(test, ssif_bmc->response_in_progress);
> +	KUNIT_EXPECT_EQ(test, ssif_bmc->response.len, 0);
> +}
> +
> +static void ssif_bmc_test_early_poll_late_stop(struct kunit *test)
> +{
> +	ssif_bmc_test_early_poll_response_race(test, false);
> +}
> +
> +static void ssif_bmc_test_early_read_processed_late_stop(struct kunit *test)
> +{
> +	ssif_bmc_test_early_poll_response_race(test, true);
> +}
> +
>  static struct kunit_case ssif_bmc_test_cases[] = {
>  	KUNIT_CASE(ssif_bmc_test_singlepart_req),
>  	KUNIT_CASE(ssif_bmc_test_restart_write_without_stop),
> @@ -1243,6 +1324,8 @@ static struct kunit_case ssif_bmc_test_cases[] = {
>  	KUNIT_CASE(ssif_bmc_test_write_interrupts_response_send),
>  	KUNIT_CASE(ssif_bmc_test_write_interrupts_response_sending),
>  	KUNIT_CASE(ssif_bmc_test_timeout_interrupt_allows_retry),
> +	KUNIT_CASE(ssif_bmc_test_early_poll_late_stop),
> +	KUNIT_CASE(ssif_bmc_test_early_read_processed_late_stop),
>  	{}
>  };
>  
