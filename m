Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976325;
	b=bpE3cvBlTAuoe3LYm1S9l7HAoi4GP+OCdvWfpAlHoASx7zHvGGhmD3FadYTZzN0RyOND
	 mJ+WBmj9/x6qw6ntl6w0R7Fg8sGc6gScskCngGjr7vkfXeAeHJuhkWlThWXztFfCFEbmc
	 fR4zmX/NFLn4nHG/MlGZ5kdGIqVBdMD1YItnZNZv8tcUCrD5UlRCvwMVd+dXG4SqOphpW
	 zYu1q0EFORIGay8YT1Ez7pyA4Qj9ZMUvUj70O5Dp1NuydyDZ0ftLs5bQCxmpiqETuO8fu
	 VS1bVSNQlxOy97iSEnUKEwAaxp9pdDDVUZBU9B8a/Bk2CP0x2pvOvlBJkD+qIoY5MlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YRw+yL7UHgYFxw8cIxGiA19+ZbLOvtQjMGNay76vWBk=;
	b=wIscTVlxd2zj1Kqgx7aB7Bf9mLBccdnDHppUUGnrxf6RAnPcrDOld1acjk2pEOXVQPFQ
	 3vnHhImyrFiXnHjAvhpCuSD/ybZF5vCHl2CNzDl85/E4mTTlgN/OBpvKUZmZPLrMA7MkV
	 mvAoAVv/5LSJLNrpvIHzoDI/+J0bsTjOTbvzXiTYqT0Z6hHgcyi6bBEBCzfMjhwOkVmue
	 MouwGyPINI4QncJi4IpsylMAiiGdB09Rev2Y/VWeSsgHvwVYXIBtR3EfaZde8n2eNgyhq
	 rS/xe28g9dU9MxWpTbXKlUWqUnxSczYXN+pZvqzJJf5YE+BMibXsRECLilmPdeAEcNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gNDXuP6x;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31C0F606A680
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:52:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31C0F606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gNDXuP6x
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-731aea7597eso1161555eaf.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:52:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797976324; x=1798581124; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YRw+yL7UHgYFxw8cIxGiA19+ZbLOvtQjMGNay76vWBk=;
        b=gNDXuP6x7fmcUTSGpdJM/PJW3UsiGwCOsnpyKX5F2tAa3f5qTT4Xz98JFYLbW7jvuq
         OAwtwaDS+iYyFGjk/9GkuBtTg1k/aZakZ2wgg1UOYt7/6gQUcJ80Zircxw/XQFsYCAsy
         irkq9arb0pkTfq1rExU0CuVyT1GWzo093CzAQ7ClVLE/rD0A2DTIsvtaFqolaYVs7jzw
         q+gDlUCNDEhAu4rVy12BUTG2515oZedb7Uxz+p9WzRyg7TpemKOvEc1P1l9psQH39zy+
         il8nXEVp+D85LRZm2RcUG3kx5rC9LOSWUPCGflA0nRGb7Cc5boVtsDBw9Q859TsRQudm
         Qk+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976324; x=1798581124;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YRw+yL7UHgYFxw8cIxGiA19+ZbLOvtQjMGNay76vWBk=;
        b=RVXT6NDIxR2jY1NDUYqdZxM1fLEOLd+QEQOxXb789Tw1I0uOB4wQXwUXhflMUJD9Me
         uSnhayv1CnMMzkpzcuMYyY2LwrDUfyQGInlSeM6U/n6NHf8kJJSIXQXAlQBKM9vyh1gU
         MMfH6SpzOHESWeNlIsDfAWublhFc6rWXXP+buDLXCrbw717fMV6sLNYt6JWkPnw0gL/A
         d5euef6b80yt7U7yibHuC0xz7UP90qy/9rddDwiSLwIym/zZUs4ohcBnxwpPyTXDaXj1
         f6B8ep63Z7LVI+sY/tbi4VwXWEhGiNQw3knpqCC0OlyThCp+bay77nFGWE0+y7Lv2H1j
         8Gsg==
X-Forwarded-Encrypted: i=1; AL+hErHZu4Cm46h7hONxit6t1aVTuqKt13NV7YFnU/S77rnkaVu1MI3TwaTFKRFquLEPS28q1eCso6Pb8KGJHCU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQlZr6/dD6yOBu7W90osvFoVfrVRXKzB2KN9kbfsClbUtgjKTd
	hR1nEBEDWd5wZcxb13wfvCHsdaCluy0juZ7QxyXOigUtH5i3cZmhHYLG
X-Gm-Gg: AZFdTZdWMEn+minxJJfun8mo2M8idGztkhmtTMkjKgzaUDyDtv1Ei0io8glK7OrwxWD
	kRwCKzd8N+CG1ST4RvFaUk5pJihr789kY+KA8xWUH3EVsM3pbf5kZ6nfqgNgNVCjhLgnt3NykWc
	cYsc20Wmre6KA/Bo3sSt/0fjZSJWV3bygQR6cJl8f2sgWUwgECFf6t67NKfG7WBw5ddUbPSjQMn
	d/tC8RH+5AgobgEgmXJCyJxsUJbOKOIMyQb6OdTnPgTzFIVvRRC5nyHz+8En7uuc8n+vmSrpLqI
	z3H8IXwWvndYEDe2SHJHiNSzTXItAD9lxNBamQX7HnCMtcFcPu2JT7civP6NE5S5LqV800PeWH7
	8cqWY0zBB+KfPVykOjChcKxVTEl5EDGUH1VMauK8QX25am0gczwDnyWu01l94EFj20um607iuwy
	bDB7V6bo4SpPMdDqiaJM0Q+m1bK3o8l8xWBvP0SQEckIGAgMdWjy863ccESHyYcAy4cX440Hf8f
	30osGkp4laBaqVRvrOZ3A1OFp3tp8r7y5ji5I77bKcrYiS95UNdmxxtLCMPJ36Nr57uUdfciZRU
	EZz1NguztkO+cDErvCgnKokP5ShelMXPjbs5Q/FljA0B9Waxw4AH4eDCX8giBFvnRcFNH8Y0AZ/
	tWiD2d7VPla8SO+bkS0/k59qIXS+0V17bGDFURzlU5tMOI949pT0DIdqQHz7B
X-Received: by 2002:a05:6820:16ac:b0:71a:de33:9235 with SMTP id 006d021491bc7-73ac6865f21mr2240039eaf.42.1797976324163;
        Tue, 22 Dec 2026 13:52:04 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm8173085eaf.4.2026.12.22.13.52.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:52:03 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>,
	Aditya Kumar Singh <aditya.kumar.singh@oss.qualcomm.com>,
	Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ath-current] wifi: ath12k: bring up the right vdevs after CSA in the MBSSID case
Date: Tue, 22 Dec 2026 21:52:00 +0000
Message-ID: <20261222215200.2692079-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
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

When the transmitting vdev of an MBSSID group gets its post-CSA beacon
template, ath12k_mac_bss_info_changed() walks ar->arvifs to bring up the
vdevs whose VDEV_UP was deferred during the channel switch. But the loop
passes arvif, the transmitting vdev, together with its link conf and aid
to ath12k_wmi_vdev_params_up() instead of the vdev it iterates over. So
the transmitting vdev gets VDEV_UP again for every waiting vdev, the
waiting vdevs themselves are skipped, and their is_csa_in_progress flag
is cleared anyway, so they never get VDEV_UP after the restart on the
new channel.

Pass arvif_itr with its own link conf and aid, and only bring up the
vdevs whose transmitting vdev is the one being handled, so that a
waiting vdev of another BSS on the same radio is not brought up with
this group's transmitting BSSID before its own template is installed.

This was found with a static analysis script. The hit was then checked
by an AI code review agent, and I confirmed it by reading the code.

Tested in QEMU with a test module that builds a radio with four AP vdevs
waiting for VDEV_UP after a channel switch (an MBSSID set of three and a
separate AP) and counts the WMI commands in place of the HTC send
function. Without this patch WMI_VDEV_UP is sent four times for the
transmitting vdev and never for the other three. With it each vdev gets
exactly one.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: 6917e268c433 ("wifi: ath12k: Defer vdev bring-up until CSA finalize to avoid stale beacon")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/net/wireless/ath/ath12k/mac.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

The fix, this changelog and the test code were drafted with an AI coding
assistant and checked by a separate AI review pass; I reviewed the
analysis and the change before sending. The test code is not part of
this patch; I can send it if that is useful.

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 7872e7cb3c06..0b95f4bc97b3 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -4850,11 +4850,19 @@ static void ath12k_mac_bss_info_changed(struct ath12k *ar,
 			struct ath12k_link_vif *arvif_itr;
 
 			list_for_each_entry(arvif_itr, &ar->arvifs, list) {
+				struct ieee80211_bss_conf *itr_conf;
+
 				if (!arvif_itr->is_csa_in_progress)
 					continue;
 
-				ath12k_wmi_vdev_params_up(ar, arvif, tx_arvif,
-							  info, ahvif->aid);
+				itr_conf = ath12k_mac_get_link_bss_conf(arvif_itr);
+				if (!itr_conf ||
+				    ath12k_mac_get_tx_arvif(arvif_itr, itr_conf) != tx_arvif)
+					continue;
+
+				ath12k_wmi_vdev_params_up(ar, arvif_itr, tx_arvif,
+							  itr_conf,
+							  arvif_itr->ahvif->aid);
 				arvif_itr->is_csa_in_progress = false;
 			}
 		}

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

