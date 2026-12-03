Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287975;
	b=jGB6b/YsnO+0QwC0eypnZL8YkJc7KJcNAIDRQk5uSaAwumWruISQX5heE1y+MHz8mPv2
	 RYmeaIG9AtJTDD0JRnoM3YTAqHxi25eRL+JPAx+6TlC7gCgEbIeSwbK3ihfSWm1qwMehd
	 k84yoS/M/UpEN8UL9WvuqJha8KkgQAb508nNsBS0xEYG8dRUS6EefjK4ilFtswrNUb/1U
	 LrvdEkFCjmWje4WhxIWJDLfxp1nqHxmSZcjCTo/cy3y9KTDvgXI1FKEl1o4rVqfGcFRVs
	 hAPnKGdRYWTsyV3DowanIbBLfqWUsbfW/IB6UI2VRBSlQ/Gjz4pDD86C3ERdx0Jh9fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CTSnZ9x1OD8CnEsKPwtxiPRulZM9i9KoHOBQ6ckDNWo=;
	b=C+uiWUJylmmO3yT5OZ50kVywdFRuBXvA3nZG+srGhSgC9lUO8ndtY78jUomLEcHs9pys
	 BvKUrKjFCcddyR2/PPYKvRNKmmjydXU4t0STOjy23M0lYO0UQKoqscrdbIigX381dUk6Z
	 STik50sCo+SlaiRaGWeEb1TJWKi8IVofylnBOhBdjuJX2Q9D8MpJmKsyEz2fNjk1/Seux
	 IX6VVIfv2/O1wi9k50kp+coJVC1ot48quIigAE3AcMS7ywiXmK26fmO4uM5HP9nwwARHd
	 cXqB/0sHcRpznIuSXQQleJeiJawQqfSTdfCM1oGTqIxUSfPXPY1l0ySTIF2JJlP4hIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cGwN2oR1;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E949606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 08:52:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E949606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cGwN2oR1
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cd69954c755so10226977a12.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 00:52:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796287973; x=1796892773; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CTSnZ9x1OD8CnEsKPwtxiPRulZM9i9KoHOBQ6ckDNWo=;
        b=cGwN2oR19F6lhCJAnwljgyMY9loZQIJ/Ix5BQhfBHPnpDo/bs5fOvAXT3QLxhEKsUB
         nogJo5gMybcjTyoX0iNifYX7Vndck+n4ToL3BpWqFuMF8gknCML9qO90/4bCQaefQicx
         Sb3A+mIOYL9LL3AX4+YS6C1KfYCsg8je7cvODNPAKI1jsoxYtYHINgpUg0b6461yv7hm
         v34Z7dJnfgZGXkZSNshbJS6jbwFPW9SzhvwMWH0cnUZTMXJGdj5AUOTcV2rdvE2j6BM3
         vOefTz7j3BXrGQzbbxTMXhh058eEFoPHFc8b5kGrhLdh048O3ycZTlkXwKomfbZRMzOA
         Il8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287973; x=1796892773;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CTSnZ9x1OD8CnEsKPwtxiPRulZM9i9KoHOBQ6ckDNWo=;
        b=aXbtjyybeo3XrUsrs1h/sfa4l+pWqPPBzn3xP8ZqRWrWAS5uJguc5JsvZPLihfC0AR
         odJqmZExs0ocb1KZhakhZ9U36204Oqoz9qTHHBYHPjkFd/R3As5N/cKE94/Bw7UnNgNf
         1mgR3t8P0hGpNsn8tPwHpn/LVcZ6PyvRyLnZj1sBiw3zcG1LryjcXZzb6a5WyGGmXr0v
         B+OGdebEuk6fsZ4WSzm1Y3tBWoHYwcoNO+vtx2e1JspbwouHI+rXs/Q6z0wsnUWcvtvR
         2DZ008N7gqdoCSt+fknrrKg6yvWcuyytq+y4jZMX9BFAm1WMPdNkuDwF9ameLlmq4AX5
         Ufgg==
X-Forwarded-Encrypted: i=1; AL+hErH95K9pNLe5P85wM1sTiDI6CN6/cIdQfZh/uvXNpTE61sn5Yb2No6UTJuAeXau3b7q/wck/yBULMlgzr2s=@vger.kernel.org
X-Gm-Message-State: APuU4Z9n2mv8D0A+A6OzkAfTL6kZLvyjRS6i93K5Qc381e/2JAgrkinq
	D8EI+jxxAHv6Yzv1BeHAhj2PvNDW3gqI3gzZ93vc7Tyz+xNoFPfGArT2
X-Gm-Gg: AZFdTZfxkIxxSfb98fIwvH+CCDI875M98j6mSFYOrn68jY93X78hfZjgt5D4N2FgN/J
	XeHH+TYp0FplNLtnR/sqMhMRN1NnlfLiy60eL+TcJe98Uucdco05yr/nF1d3iMqdUaYABs0Pcih
	XzdjLlhfYTMdnxjKHM25J7OuEYwpRrNIB8Wle2FHFsBAhdjvfCP4uV0hu2SjYA0XibS4foj2jxb
	6uPUk8rIM/BhJ7JJMZy9l+DUScmuyGsuZkD6tlqw2B0UnK6gui2qAJ+tmUleR/wzDY/ABvXHzcm
	wFY8pnZE0s5dEjME77otljuadvMY8lMJuv/ISKSQZPC20FRjlI/QCutzMCtDT8fzwXCu4RDVi0r
	FadCrMncFXkE1R5deZdFCHMMwMZomF1EnnQGPFDz4g46fuTXPDVzZ6PMOP3WCnjuTbVatkh3GSi
	ykLwknLF3x4xABcy5lH80E3UavjffoZkiSfeMpa+ZGnR8V/SrCoKjpPuFZJwBG5pEEkmVVP5g7V
	TaqidubkSv+4AfmZOn1n1OcWL1SxAdiQnjlOSrNU8m0zxGaxZZhx6L9Aj0GgA3ugJlvZLsFMWjv
	vrkearFxxzqlfUHIhV+yQWn4IvLEAXGC3cPz1CC8t6o+iZfKTKgAtK9aAQOTqKw/4aDjbiC9T4V
	VEHgTHwxDPqYdSyNjIE4s8/5bpB8Ew9ziiQ7D/Ku1LrX8aRJgJVI86nBDfu6TYtlxOJO5wxgkL+
	a9lpp+D1hnFEve0vV1AWv6wi0VNeAX/Go++G1NghHM+eaD
X-Received: by 2002:a17:90b:3c07:b0:3ac:3588:b548 with SMTP id 98e67ed59e1d1-3b41c9b2529mr43746180a91.13.1796287973306;
        Thu, 03 Dec 2026 00:52:53 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net (ec2-52-12-158-62.us-west-2.compute.amazonaws.com. [52.12.158.62])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4efb59622sm21046783a91.4.2026.12.03.00.52.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:52:52 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Patrice Chotard <patrice.chotard@foss.st.com>,
	Sean Young <sean@mess.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: rc: st_rc: stop IRQ and unregister rc_dev before disabling clock
Date: Thu,  3 Dec 2026 16:52:47 +0800
Message-Id: <20261203085247.2392209-1-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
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

In the original driver from commit 80f93c7b0f45 ("[media] media: st-rc:
Add ST remote control driver"), st_rc_remove() disables rc_dev->sys_clock
before calling rc_unregister_device() and leaves the devm-managed
interrupt handler active until devres teardown runs after remove()
returns.  If userspace still has the RC device open on unbind,
rc_unregister_device() invokes st_rc_close(), which writes IRB_RX_EN and
IRB_RX_INT_EN after sys_clock has already been gated.

Commit dccc0c3ddf8f ("media: rc: fix race between unregister and urb/irq
callbacks") later split rc_unregister_device() and rc_free_device() so
drivers could stop their IRQ or URB callbacks before freeing rc_dev, but
only added rc_free_device() at the end of st_rc_remove() without stopping
rc_dev->irq first.  Because st_rc_rx_interrupt() polls the RX FIFO for up
to 10 ms while pushing events to rc_dev->rdev, it can race with both
clock disable and rc_free_device().

Unregister the RC device while sys_clock is still enabled, free and
synchronize rc_dev->irq with devm_free_irq(), disable sys_clock, and then
call rc_free_device(), matching the probe error path.

Fixes: 80f93c7b0f45 ("[media] media: st-rc: Add ST remote control driver")
Fixes: dccc0c3ddf8f ("media: rc: fix race between unregister and urb/irq callbacks")
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Based on v7.4-rc5 (fe6ff8d5d675); applies cleanly on media-committers fixes
and next.

I don't have STi hardware, so I tested this in QEMU (x86_64, KASAN +
PROVE_LOCKING) with the in-tree st_rc.ko bound to a platform device using
reserved MMIO, a CCF clk_hw clock, and a virtual IRQ.  Unbinding with
/dev/lirc0 open and st_rc_rx_interrupt() active on another vCPU reproduces
sys_clock turning off while IRB_RX_EN is still set on the unmodified driver;
with this patch applied, concurrent unbind, system suspend/resume (wakeup
enabled and disabled), and rebind all complete with 0 KASAN or lockdep
warnings.  Also build-tested on x86_64 and arm64 with W=1 (0 warnings).

AI assistance: Claude and Gemini helped trace the teardown order, write the
QEMU test module, and draft the commit message.  I reviewed the driver code,
test logs, and final patch myself.

 drivers/media/rc/st_rc.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/media/rc/st_rc.c b/drivers/media/rc/st_rc.c
index 211e06e744130..9274d28f23bcb 100644
--- a/drivers/media/rc/st_rc.c
+++ b/drivers/media/rc/st_rc.c
@@ -201,8 +201,9 @@ static void st_rc_remove(struct platform_device *pdev)
 
 	dev_pm_clear_wake_irq(&pdev->dev);
 	device_init_wakeup(&pdev->dev, false);
-	clk_disable_unprepare(rc_dev->sys_clock);
 	rc_unregister_device(rc_dev->rdev);
+	devm_free_irq(&pdev->dev, rc_dev->irq, rc_dev);
+	clk_disable_unprepare(rc_dev->sys_clock);
 	rc_free_device(rc_dev->rdev);
 }
 
-- 
2.34.1

