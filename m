Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798817195;
	b=11B2/RbiGuU0G0aXcO02EYD8wZ84R6jPZuSr+PySYHemJBlvpwAxIfxZLh8aand1jn6o
	 7cRtgUjTLFp4IJIemNXOcIXMBuoCMLNzOVUA9sBMXU4XVGaVKTMt6MlQW8mIosM8mcc3R
	 /xCDBqjJ/1OHAf8/bVDRnYQuQbztK+w/iY2gSJEJCjKEL4Ht45KTwuU19PODnu9ebbEt0
	 oKeJWS0z4p4+Ui1cpdrg+qf7/HtqIcxYeJMYy5Tcyht1gI357B3e1vqX21t467Lyc4ppA
	 E/TSQ4b/sa/nnyoNFbWo9ntaDwz8x3BrSRUf4UyuScewKF03IYlqXXvVOvxH2VrC/fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798817195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7YlG7PHb1zMCaR5pXaFkVr2vu/M3FqWbMIgiNej4cpc=;
	b=j47ppzuQ9LovOtWbgPtCCbV0Z25SR7y0P5TghV2nKcfVFMIDpUlkdiy95E3aJQMvgtDP
	 bCPp0wnO34Fa89h5Tgz8WR0HtbbxgNrzgX3nTQZg4mRQcV4E1VAXpWkwL5+S4mEuoJpS9
	 egj8kXwEPwj7YvOcNcSpgbThOAp9dxsZ/52kKXULLm0/eI9/mqIGIFo8/Veu63FQCchHO
	 lbmvRvXdoOoJgjwLKY1gQjk15cu5XrlWDN7cUHJOpmECxW+DYCghUbigsJi08jDIep5K9
	 Z/d3RgFhMFQbTjU1FULDqCnSpodKRj0vlhqe6x+bJsRL+9vQkNLeQl9LxIhKeqDwimg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KWntw7m0;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D60D606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 15:26:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D60D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KWntw7m0
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-387486ad5abso16831171eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 07:26:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798817194; x=1799421994; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7YlG7PHb1zMCaR5pXaFkVr2vu/M3FqWbMIgiNej4cpc=;
        b=KWntw7m0va3qkPysnloHMusMXy1uR0p5VnV+lQErCIsDPP+eMXdht2OhlOjUYJEoxB
         +aXZH8gySSVB0q+XgogSx8yynKyzulMMcDQMuXVxYfQ7UTMAdw7VEIxkyb6oMP9Cv+YZ
         mD2R3ZPWyReOyCUioxkdxqB16amhR0uSfL/Bn0JVbAcbT/1JO6NC0+qAu/8zJylC+i8D
         JWyEJ24VBBSH1vfjsxBp7oL+Rp/10l5n5jz8UMiT36BMOwOeGjPfPMe+fqrH9OgtdDv1
         xmBxq9G3omFI+T8K4/yq+w+WbZLnxUytG3K3VcnYIBzdGDSoDiT3ccX+rxtO5xwB6eL+
         QKig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798817194; x=1799421994;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7YlG7PHb1zMCaR5pXaFkVr2vu/M3FqWbMIgiNej4cpc=;
        b=iCFGPI/SFIzWh4yNriSh3y7ddeXa6hqA0wBfwXn2civWnnwiXzY7y4nH0v8XWXbEyS
         brJFvjgCKedp1b2U5UtcIAK3nA8qVmLjJ/MA6stAjbIGdqplXmoIZlGg7SY1gta7LA4l
         QwJGlyG1YFuHKAm3gMK0QxEds2gXd74X4eD+RimyiI8bQRBgqrNp7JQkh2GxJ85poUOF
         2i4cjUBe/+83LTAQ9FNGFZDLDU8cVg+yykWFdv+ZtnLP/UeIlQO1gyfJyjEISgd7Aey/
         Q8HY9wyy/9Sj3P3ti8xsPEuPMM9EZmyJT0I0U3zVW5S71UPL1E5mAJ6A/VYdmrFD+I5M
         z4Vw==
X-Forwarded-Encrypted: i=1; AL+hErG8/50FftCXPwbVyNE0vo24+A7tPCPt9yldv8kKR5x8LVCeQ7evAZzCDdWJ1ZazJFeQ6UJcsVRkhKR728Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfQvKqqNRTjaTGiNavsVdEnTSXJEW5s74a6rfxTKAubchurY4M
	h9gJx7Fks2Y5cfd4wt4MOcDc1QHcBmCbV1Jvt6kleMb3dJjIcRSpY7AX
X-Gm-Gg: AZFdTZeadeIN53tiXmRaUBrNYoSQm8211Jw9nvIZ6hGHYndg8o33BatTZ9b03VxSxm4
	bwhHTCkcd8ZsTpuMMKllkdO4DpLfHcfKGIVXtgzVMQ+IUTMaFDpdBcgWWQSZ/nRddenRiGZj3cL
	sJe+m4oE0por29xrhmQ1Jr3VdZG3xHLs3VJisqkWNcomLOXluf86FSbTLDT3rJ6SorEfQAv67pn
	uOpZoZEtFy2Z9aGWF/SoUq24VE0rM4fTfe25qry16OPur6oiNGoBkk9m61yM+Mf3lLIGKdr/HvG
	/nlRLC7o8qIJCoeNrnKN9vxSf0RaJTZOKjSkGxpLgRZcHYm9alfy1ZOEjy2qSO3gKQ82+4W/zaq
	z0M7RcKvXVFXDyeGQORNvmp45s0xCplQEGZuOJxorTCC5umZGXEueQri79tV2PxutpdRs4r5AqY
	7nStCEAFvrxH9YNw6WQOk73Syw4p1bZkiLSS1k0KYr9EdWw+DZPXSU69Fzf/pS2+bAarO7zWFzN
	gY30OaTz/xZ3IudziMrFNb52CsQQYDTS+R8K4HPCAXQg/AcXfFrJqX+RVpeH2Uiw0mRIBGNNan3
	r4qJ4DgSXt7kBSyx4204/P04oEDwb9qKwcoRfPSyQ8SAmexLX3dQllx1g9nWxBO+pDwSYmd9JYK
	bOkN9PWPOevqld1Ct
X-Received: by 2002:a05:7300:80d6:b0:387:43db:4d6 with SMTP id 5a478bee46e88-38b18345ef5mr52833949eec.5.1798817194337;
        Fri, 01 Jan 2027 07:26:34 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm127173639eec.4.2027.01.01.07.26.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:26:34 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Robert Foss <rfoss@kernel.org>,
	Arun Iyengar <aiyengar1990@gmail.com>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	Gyeyoung Baek <gye976@gmail.com>,
	Igor Paunovic <royalnet026@gmail.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] accel/rocket: Fix the removal of the NPU cores
Date: Fri,  1 Jan 2027 20:56:24 +0530
Message-ID: <20270101152618.1e69f08d28578c16@lapis-mainline>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Two fixes for probe and removal of the rocket cores, both for stable.

1/2 locks the two against each other. 2/2 releases the resets, clocks and
interrupt of a core while rdev->cores, which they point into, is still
there.

Changes in v2:
- Two patches.
- New 1/2: two cores unbinding at once could tear the device down twice
  (Sashiko).
- 2/2 has no devres action any more, which would have deadlocked on
  rocket_cores_lock (Sidong). Each core has a devres group instead.

v1: https://lore.kernel.org/all/20261230104711.12a127184be9-utsavbalar1231@gmail.com/

The lock in 1/2 follows Arun Iyengar's v4 4/7. On top of that patch only
2/2 is needed (git am -3). With Sidong's "Count a core only after it is
initialized" or Midgy Balon's v13, one hunk in the error path of
rocket_probe() conflicts: keep their lines and the devres_release_group()
call.

Tested on an RK3576 (PamirAI Lapis One) with KASAN and lockdep: v7.4 plus
Jiaxing Hu's v19 1, 4 and 5, with the resets and clocks still taken the
way mainline takes them. Failed and deferred probes were forced with a
test-only parameter. I have no RK3588.

On the board without the patches, 100 runs each of module unload, rebind,
a failed probe and a deferred probe give 1400 to 2800 use-after-free
reports per test, from clk_bulk_put() and
devm_reset_control_bulk_release().

On the board with both patches, 100 runs each of: module load and unload,
unbind and bind in both orders, a failed probe, a deferred probe, both
cores unbound at once, unbind against rmmod, bind during unbind. Five
runs each with delays added inside removal, release and teardown. No
report, and the NPU still computes the right results after it.

In an emulator of the board, with a delay added, unbinding both cores at
once oopses in drm_dev_unregister(); with 1/2 it does not.

With Jiaxing's 3/7 the resets and clocks no longer point into rdev->cores
and only the interrupt handler does. In the emulator a DEBUG_SHIRQ kernel
then reports rocket_job_irq_handler() reading the freed array, and with
2/2 it does not.

Left to Arun's series: a file that stays open while the cores go (7/7),
and a rebind that takes the slot of a bound core (4/7).

Utsav Balar (2):
  accel/rocket: Serialise probe and removal of the cores
  accel/rocket: Release the devres of a core before its slot goes away

 drivers/accel/rocket/rocket_drv.c | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)


base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
-- 
2.98.0

