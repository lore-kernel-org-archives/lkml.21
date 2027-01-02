Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798892249;
	b=vD9OQQ+a3cbmvkb24hZTZR/DXrmQ/eSHy5i7v3sc8degoqBU/9kG9lxRg9isUkQ5/CPg
	 OV+wOKSVF8d34ZGXsfNs2SnUePC9Kf0I5yUUmJVVEJ55N74jPeXoEcvKxqV6n8Ifbk84z
	 oeIu6RrvZERIGoWs8Fdu5f1J6Nu1i6Pz8e7fAPUhtQrKy5JGdpfGnT73Zg7DzA3KOrLY/
	 Dpi0n1GCCCGUv3Sje8/QUqNHblbeTaKb3HT9eOUTh3BuktDtOj2KaXfTlUffm1SmrP3yy
	 tEwt1jGEhNdru59y8vkkKd8VA1M9FzizRLq85M5waCeIBw6FUqlaWHzEjREUOikw2WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798892249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TIG/EntDlya3tCOHKgCNIUdn5nZZUo0YJUhFbcuer/U=;
	b=tZo0eMRwMTJCS8JEXKbBBEb3y/a9RC6K2xpsKD9DP1XRJYdE+DXZ7sTqESrDOJ6PGE9g
	 I1n2xyuzfRYSvhkJdwdNzVWygk4bdJpalnSaTQyFaARarpcyH+15B4CFtxbLccbS0jBuj
	 HHPbBjDRl+f69bg7kvYDWETnYHJ/93zC9nje/VCHySm1pQXBNoj8h+/Vqq6/2PR8Uz+PW
	 4C5a0N8UbcXPvNNATXX8HpG/6XClyaOwJtE65oit8niF3gr3zsP3bK8mYkkraYz2S8CMI
	 KcPpxacTVamsCj5SHdPGXh+PK+dKUYA5oZnAspwxG8zO7XfaxJ+Z71JSHU54B7zmYmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zpPmdLAZ;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A97A606A686
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 12:17:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A97A606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zpPmdLAZ
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3282db206d3so608416eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 04:17:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798892248; x=1799497048; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TIG/EntDlya3tCOHKgCNIUdn5nZZUo0YJUhFbcuer/U=;
        b=zpPmdLAZE5scVA+UfdjMijxcMA8icqRa45q3pU18fl2JVb1Ej9If8V5iDgNu+izG1/
         27ZWiMnGwE2sq9nOoAay1xT6CmJbFsyb73P1Ngmmx+a+LwSjEhStn+YrqIgT+d8VZg0y
         XpmW/WkngzyaxlMA/JhX93K+RmC/8xi4VvTYN1CDC8AFk+452fqIcKbY7SdhIFVvyvXE
         pxB4+hNipn6AEJ+WhJDftN3UTM+Y5UnX596OhBV4BtcoEjNnx+fjRV8+oTjLJIRX2Fe+
         cll/huXJ2ZHqdFKLNi1FkemzF65gLtxuZKVMBbnAq3SUV1NcBLwiwVh17nIc22r5q3W/
         3BKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798892248; x=1799497048;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TIG/EntDlya3tCOHKgCNIUdn5nZZUo0YJUhFbcuer/U=;
        b=sBNb+AXeoM0Dro9uU5dFbeBnH1gg8Y/Za+Pu/qMvEDX31vjjKt5FpwjBDYaspMRSJP
         w8EbXanNkvhbKAuux+X3F2LFfyt4PXwQCzWBFaiTAlxeEWmyuNIwd6Z6nbQ0u1E1ycg1
         XnzQVbPvLVRNKX1knNVCzpIZpqP41WIbj6n5gqX3hIVUu2mDmHpQGyY831cdOLBe1pOy
         Zy+9/mF1v4kHL7L7QXqehzdcoGM1mfY055ySR1tMxQnaQ8J5fiINLmOLL6uhCjmWA1cJ
         Vptj7se9hJ5W/vmS9yt+uY/QWqlc9wqKIjGAztMbIempSk2atvjWM9V4RlR4h09GNsYd
         Kskg==
X-Forwarded-Encrypted: i=1; AL+hErH5mfVHdIwxBuWEFXq1SHGhxPiADamYtbrd8zIIj9vX1zmyPoHs2LNhsAv+LppsJ6eDQK/QR/rBXH5DN20=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzPlTtdoIDbZg7Dp9Uo8OYpmOGNTkcrq5x2QYAtxH6IEGilgMT
	SthkbBKAhaLzXvoXbRss3FBnOVuxxhAI2ThmgYmcjlBAEk5fUh1+WSP8sgmK9Iu0
X-Gm-Gg: AZFdTZeHmKjIplwtS2sdATCHpSkC56S1Op6Fyc12T9j6GcZ7ey+CEiwY9S4n36kA+Oe
	GQ3vo4NtWHimMV7FpBeqfb9H54corkGBZdUtp9Ixt1FIXxrlCn5E+exXrMjkys6bm1Uluvzn5Nl
	VCKtOh+pNK1aHiP9om8BboRINLOifrf1hH3zIetFPxu50RQNkwDp16Sq5e34PFRhMWBKkF7CNjT
	bQpYTAP7NfcnyRIZOIA1CUTzdXrBHl9dp5L870jxI512HtKa2QG0lPRITMOKabUZiXa796EpAeU
	90LkgbtOLKwnl0UjPG8xkMsYCsJMN+UmWmLt5KHzfrRUMgBvNauJkS2eI/dDtoO32+iYne6ei4z
	JGWuiyGrpi85vZSGyzbdJt4Fyh9vPJRNhlCBeJmegCQ8zOh413XzYhfoe83A0yPHfFciHu2ed6M
	dDIb3e1rJ89Omd0E0hlxihQk6yk9SLGjO0DoUpxrXtcn3c3DumwfHlxhzXIn0b79pZIze66UJHM
	1fwPiQ6zrfHcTaunnR440xr62Mvta046pceZYuZtIU/EpxXAnbvJRJTsZohmEtJVnVDN2qw0XNA
	nvXcYWrvDaG55Yln79AcWMMe2Ec8mNgWbU54zA1D0j+yh781uQEXIbEJTRL79QZmvImYIXncViz
	BHSopO6vLsKP8ZL3pdmzd0FhwewDPj03oxmv29g==
X-Received: by 2002:a05:7300:6115:b0:38a:4c47:fecc with SMTP id 5a478bee46e88-38b2790c569mr53482680eec.14.1798892248244;
        Sat, 02 Jan 2027 04:17:28 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm79944766eec.13.2027.01.02.04.17.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 04:17:27 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	linux-pm@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] pmdomain: rockchip: Wait for 1 us between polls of a power domain
Date: Sat,  2 Jan 2027 17:47:22 +0530
Message-ID: <20270102121714.3e60f76134b803b2@lapis-mainline>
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

The driver polls the status of a power domain with
readx_poll_timeout_atomic() and passes a timeout of 10 ms and a delay of 0.
Since commit 7349a69cf312 ("iopoll: Do not use timekeeping in
read_poll_timeout_atomic()"), that macro adds up the delays instead of
reading the clock, and counts a round without a delay as 1 ns. The 10 ms
have become 10 million register reads.

On an RK3576 a round takes about 4 us, so it takes 40 seconds until the
driver reports that a domain did not turn on. I saw this on a PamirAI Lapis
One, when the supply of the NPU domain could not be enabled during resume:

  [  766.231389] rockchip-pm-domain [...]: error -ETIMEDOUT: Failed to enable supply
  [  805.865214] rockchip-pm-domain [...]: failed to get chain status 'nputop', target_on=1, val=0
  [  845.583515] rockchip-pm-domain [...]: failed to get chain status 'npu0', target_on=1, val=0
  [  885.303478] rockchip-pm-domain [...]: failed to get chain status 'npu1', target_on=1, val=0

Pass a delay of 1 us, which limits the wait to 10000 rounds. The driver now
reports the error after about 26 ms per domain, and suspend and resume take
5 seconds together instead of 124 to 131, without the time asleep.

Fixes: 7349a69cf312 ("iopoll: Do not use timekeeping in read_poll_timeout_atomic()")
Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
Tested with next-20261229 and a few patches that the board needs, in three
cycles of s2idle and three of deep sleep without this patch and with it.

The supply could not be enabled because i2c-rk3x does not work in the noirq
phase. I have a separate fix for that.

 drivers/pmdomain/rockchip/pm-domains.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/pmdomain/rockchip/pm-domains.c b/drivers/pmdomain/rockchip/pm-domains.c
index 44ad85baba05..5c601cf9d150 100644
--- a/drivers/pmdomain/rockchip/pm-domains.c
+++ b/drivers/pmdomain/rockchip/pm-domains.c
@@ -441,7 +441,7 @@ static int rockchip_pmu_set_idle_request(struct rockchip_pm_domain *pd,
 	target_ack = idle ? pd_info->ack_mask : 0;
 	ret = readx_poll_timeout_atomic(rockchip_pmu_read_ack, pmu, val,
 					(val & pd_info->ack_mask) == target_ack,
-					0, 10000);
+					1, 10000);
 	if (ret) {
 		dev_err(pmu->dev,
 			"failed to get ack on domain '%s', val=0x%x\n",
@@ -450,7 +450,7 @@ static int rockchip_pmu_set_idle_request(struct rockchip_pm_domain *pd,
 	}
 
 	ret = readx_poll_timeout_atomic(rockchip_pmu_domain_is_idle, pd,
-					is_idle, is_idle == idle, 0, 10000);
+					is_idle, is_idle == idle, 1, 10000);
 	if (ret) {
 		dev_err(pmu->dev,
 			"failed to set idle on domain '%s', val=%d\n",
@@ -563,7 +563,7 @@ static int rockchip_pmu_domain_mem_reset(struct rockchip_pm_domain *pd)
 	int ret = 0;
 
 	ret = readx_poll_timeout_atomic(rockchip_pmu_domain_is_chain_on, pd, is_on,
-					is_on == true, 0, 10000);
+					is_on == true, 1, 10000);
 	if (ret) {
 		dev_err(pmu->dev,
 			"failed to get chain status '%s', target_on=1, val=%d\n",
@@ -578,7 +578,7 @@ static int rockchip_pmu_domain_mem_reset(struct rockchip_pm_domain *pd)
 	wmb();
 
 	ret = readx_poll_timeout_atomic(rockchip_pmu_domain_is_mem_on, pd, is_on,
-					is_on == false, 0, 10000);
+					is_on == false, 1, 10000);
 	if (ret) {
 		dev_err(pmu->dev,
 			"failed to get mem status '%s', target_on=0, val=%d\n",
@@ -591,7 +591,7 @@ static int rockchip_pmu_domain_mem_reset(struct rockchip_pm_domain *pd)
 	wmb();
 
 	ret = readx_poll_timeout_atomic(rockchip_pmu_domain_is_mem_on, pd, is_on,
-					is_on == true, 0, 10000);
+					is_on == true, 1, 10000);
 	if (ret) {
 		dev_err(pmu->dev,
 			"failed to get mem status '%s', target_on=1, val=%d\n",
@@ -636,7 +636,7 @@ static int rockchip_do_pmu_set_power_domain(struct rockchip_pm_domain *pd,
 
 
 	ret = readx_poll_timeout_atomic(rockchip_pmu_domain_is_on, pd, is_on,
-					is_on == on, 0, 10000);
+					is_on == on, 1, 10000);
 	if (ret) {
 		dev_err(pmu->dev, "failed to set domain '%s' %s, val=%d\n",
 			genpd->name, on ? "on" : "off", is_on);
-- 
2.98.0

