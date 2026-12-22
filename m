Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965334;
	b=UaFT532eAtFGhczd7vY1Yj49zr0xmJ4+bJpeF300xa6cr6T1ZO0t74DXOFuu63huTxHY
	 qE0SCBC1HMeJJnKzREzevNnLyOzFX3zMi+E/MAOXWNsmtGmqdC5qkyWhnvYlY/TjZpwIV
	 Qx8pplE0kjImcWdsoZEgp8GM3wkAQ3GpwNeNWaA/gRzXCPK9sl949vkWHiJYlLSKmxJIj
	 RelQX3aTd8z+pRxidJYjK6l6ilZ+jIDCjlwqa3KZcuAq3QycgbTzxmdksq9sKNnkedlYC
	 7AFffDqUVS5/uc1tZeSGSek2FJEqZ8rWKDDII2A4+UYtVrC0WICio9NlT3Fo4rfZLHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965334;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=fZQ/uwOez7FaG9uYvhse5+MZJjIRvNxfz+hbtxGBDJw=;
	b=aCI3Oda+3jt8mn4d+PMJrNXRdpSCBD92+Qax2V77LwHX2804CAsjvUwlBe94gZBvDZPC
	 XjtD+4IexS1HpKk5b5wIQ3LAUd1MHFkZANVsCZUsayyDntdE28Q4RrvSezsZ6drJ5yB+G
	 GVQZvGuJex8zFelYxQfHpNq5PGISkfX0rqy/fAI30XShLsknRd5A+mGQiqgP4B8p2isw+
	 Ks7E5iRKVigrSLwX6LNtSho8CvkDWH1RCk9/mdIXKJk/UOUZxBpl8RAs20cMl24gUduBz
	 EVlUlR5EBlXS4jp2Isln3oVW9JixPooNx+SKWmClX1BpkRv9FgB/n8D+Tp3db3+XC7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=qt0WwIgb;
	arc=none smtp.remote-ip=109.224.244.123
Received: from mail-244123.protonmail.ch (mail-244123.protonmail.ch [109.224.244.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24288606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:48:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24288606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=qt0WwIgb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797965330; x=1798224530;
	bh=fZQ/uwOez7FaG9uYvhse5+MZJjIRvNxfz+hbtxGBDJw=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=qt0WwIgbaYx6dl+vV0NIflB6U4CbZlSTF1heAWmhbJ7bnL1erGwAWK6h8LfczQ9Rj
	 0qwTMVpLbuIVnNd7uf7Up7SdYmCyL1KEdJnoJIPC6UNNJFF3hdbDM4DHALG/oQ39yz
	 F2HXL0J7ViULys0VAi6Uvw7tMe74iDDSkT79BHFWQLAWSw1idFJ0AJdiHVUbMUykXf
	 UCuO7+FsoNpHXZsbZKl8tLA6AmqOk0mFixiOh3PDU45+Cqolg8PI+b8ppxq54+bWYB
	 oiQ/9PC2FqsraKvxWBT6C/Jd+x7ikEY6R2PS/EWOOOS/bXBAaPdVqKXyNRhG7vwh6z
	 54igr5qJWI5lA==
Date: Tue, 22 Dec 2026 18:48:44 +0000
To: yaolu@kylinos.cn
From: =?utf-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Cc: harry.wentland@amd.com, sunpeng.li@amd.com, alexander.deucher@amd.com, christian.koenig@amd.com, siqueira@igalia.com, amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] drm/amd/display: Fix dm i2c adapter lifetime on teardown
Message-ID: <8A-eyMHUFadmZ4JfX95A88X9VphuV0jVtYGoExsQN5nFSHF9qojpZgryvbZSYN9vCQy_TfH0r5Ettbbs7Ro1OMQ-kJOjsNE5Py67YzJwIw0=@protonmail.com>
In-Reply-To: <20261111021925.63610-1-yaolu@kylinos.cn>
References: <20261110070204.307887-1-yaolu@kylinos.cn> <20261111021925.63610-1-yaolu@kylinos.cn>
Feedback-ID: 19860221:user:proton
X-Pm-Message-ID: acb0edc4d6773308a68b9d5944f880246484284d
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Lu Yao,

I tested this on amd-staging-drm-next (e7b61e848adb) in KUnit with
KASAN, using a mocked DC. I have not run it on real hardware.

I can reproduce both use-after-frees from your commit message without
the patch. With it they are gone, and the adapters no longer leak. But
I found three problems:

1. When the driver is unbound, i2c transfers can now race with
   dc_dmub_srv_destroy(). DC register accesses check dc->ctx->dmub_srv
   without a lock (amdgpu_dm_exit_ips_for_hw_access()). Since
   e4ae30a12aa9 the adapters were already gone at that point. With a
   sleep added between the kfree() and the NULL store in
   dc_dmub_srv_destroy() to widen the window, I get this for both HDMI
   and DP:

     BUG: KASAN: slab-use-after-free in dm_read_reg_func+0x16a/0x270

   Moving dc_dmub_srv_destroy() to right after your
   devres_release_group() fixes it. Two more frees then have to move
   with it:

   - dmub_bo, because the IPS exit code uses shared_state in it
   - dmub_notify, because after a failed init HPD work can still do
     AUX transfers through DMUB and read it

   destroy_workqueue(delayed_hpd_wq) should stay where it is, because
   that work uses hpd_rx_offload_wq, which is freed after it.

   This touches the same lines as my delayed_hpd_wq patch [1]. I can
   rebase mine if yours goes in first.

2. dm_test_create_i2c_oem and dm_test_create_i2c_hw_bus crash, as
   sashiko-bot said. They pass with this in dm_test_create_i2c_setup()
   and without the two kfree(i2c) calls:

=09ctx->adev->dev =3D drm_kunit_helper_alloc_device(test);
=09KUNIT_ASSERT_NOT_ERR_OR_NULL(test, ctx->adev->dev);

3. devm_kzalloc_obj() is not in amd-staging-drm-next yet, so the patch
   does not build there. I used devm_kzalloc() for the tests.

With these changes the race is gone in my tests, and I see no new
failures in the amdgpu_dm KUnit tests.

Are you planning a v3? I can test it.

I used an AI assistant (Claude) for the review and the tests.

[1] https://lore.kernel.org/all/20261216-dm-fini-hpd-wq-v1-1-f81714843530@p=
rotonmail.com/

Thanks,
Eren

