Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795974765;
	b=TFhOskb6WQUOzRzVrLOAWfoujA7fqwJJrhfCflK4PSOR4LeqtmnyRPjOX+aqFOtpHqgp
	 gzU/9z1wWQaMlIjEr3nqHwadkL/QiddALtdeFBhGTh0rwboL2sE/JtM0tOb4Xqibec8c3
	 +XIX3CEAcc9s/yHLojKgfxXbV89YPlDsVIfKpTKimhg8lZGhuFw0icYcfcb3oFq81p6BL
	 NQld72Xekcx7FXt6Q9Ndd6poKzLxCeVJiAV9L5i/xe9S4/8JOhyn2e9vbalceJZihigJ+
	 qZoaiw+3Y1ovh9o0NvooW3yPNkhQMYdzLU8Ju259actJKc6RH+uh8wozYDEKlP6bodw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:User-Agent;
	bh=6O60BMW28OwzmifnjLvjd0DVc+1+4CqzgM9Q+CuVIbE=;
	b=UPPOpAAOSUislEFoVDWpt1KBv7w6HbcZpiU1OUSaL6IDAyhT3+dR6uq4EajJTnCxpzaT
	 kcSSzMH9uK4r+gJd57EM0VUjpHRCyYv6mMHgF2IHWkb8sINslmSRvr1CiefLHTBu5+6hV
	 e/SHGhdNY3fppKsNi0FkJlf81QjzPo3SFuw8/GvEwogjpHZsWqVuiNOzz606CTOBG0ECk
	 wxepm4e/ZVOe430nuLzdzvyzdEajVsSHRPIDU2HGX1VN9Udrewg/WghYENL0nKp8QaUPh
	 f8hT9Pj5+ok2sO9o8NVAr8P08dXMwpniDRorQOgqLyETtr/Ec/UCk4mzt9uVIQLTfsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZcEKFlPz;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F20C0606A325
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 17:52:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F20C0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZcEKFlPz
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-33fb4680717so665315eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 09:52:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795974764; x=1796579564; darn=vger.kernel.org;
        h=user-agent:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6O60BMW28OwzmifnjLvjd0DVc+1+4CqzgM9Q+CuVIbE=;
        b=ZcEKFlPzeoxOqNujvZl4DkNTv6OPE4PUwU8S+ZvpT67BOIZxB4hioX3r4L06YW6Mk8
         tXhY+Id9P8XB9CBC/JpvPn9D9A9XdvH51SO6xbGdtQiQZyE9h8hXdYySVNxK967REa9s
         43ObNSrMqmqiO4Fi6N9mxWb7FfGqW/wG4aQnPiC6Tmt+5P+BMcXz4CzW/O2OyPdGr1UP
         9srAMzqu6vzY517O8cY1gjbgM27s0iiX4UJF+u8cR7XxXF2JtmioytabBZKkQkGu8oSI
         m+1PQejDlrG2KXEKC2GzjDVAbINpaZdgdwARaTmVtCBd5KyASmodAoT0Wr4YyoeZDGW6
         kYuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795974764; x=1796579564;
        h=user-agent:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6O60BMW28OwzmifnjLvjd0DVc+1+4CqzgM9Q+CuVIbE=;
        b=oZJ9XuH0Fn7oJQARNfCcxXv52c7FxzsnbE1Dh+DVZd5YyZsrVSEdExDUppjz+Sx7nE
         q4qQAyt7FJgaIhgZt4eaxAMNjNKUig84BMixc1l1IY1Zk/cSGqH3oIgLp/eF+PaRQo4m
         WyZsDAYf95MeWCchYBZxmfRXC438bzeKwWmaYHp1PLM5T2xyOAJUpVgaMLvPH6OmWX77
         wruIc0MSwwElod/eWZhekSMs7MimZOVlixFXqS8ILoARQPTDmME/RnNMP918mOEJM+GD
         m7CbAWaPnxpBbDIS0FpH7aA3YotEKJxxams9wCf1yxyydSVg+IPH8jeTZMPOM4Frpohv
         X1pg==
X-Forwarded-Encrypted: i=1; AL+hErFgiSYe9WfnLC3W4E+tN4tP8xaqn+bdp9q+T/Uirip/WQFzY9EZRPoN/ui/NNPqWjshLKjDX45bINWrAvA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+gZUW05Er7hMF2VoFxK4H8WZIuOaqB++FG9csg1FL5Vxw3khdi
	3tvj4qdJescoVr0OKqG6i0jpN+E21pSvwpXQgnAWNkXFTbF/FixDH971
X-Gm-Gg: AZFdTZd3ygdDskJgU0xHcN2VIXtwxn+7wXR5bfZgs8Qqld2Va86wyN0Iwutfo8H0EJt
	9r9cScqYbaudOzfVMUJa5EFnl+YeplCDkxajHarRWdaa+tVwVNAqDUMpXlCmRMYvM3ekOB8v/pO
	Rt49xdpdpt9iaBNXaWeV/lDgWSX7ILBImxR30hG9avuSuO0speKO4EMCvaL/DVmZzciAyigp4G2
	eatHirYZkOhqS8PvAOFAT14JZ8vV4N2WfxQHI+z5eKFWNbOYk574cdZFhx1O+4etv3yt7WIvYgT
	efr42aTKycFt+rKsk2oui8eR1Fbukt7XHdDvizwXSFUwXASBghOBeSspRWCGLwXmdntTKn9qCnL
	dQ+S1h0K/ZegTpEHoBj3bcH9VXLHf/OyWyd473PvL3pJEnfIDGDXQ1VwoaRVtvnwjCRWeIiIAKD
	OoR9qZO/w00DdXqdm5jbZJWvSJjIZkwKNf9A1NnQd4dUGLqS2bGR8/2gr2uzVZNDacLl2qNxoBj
	IGHj8Ky1JzdcmfF84EwbbqjglWaPttkA4E8kLB9r5nlwpGAEHUOUX3kzkfaCBZxT1AQj5sCP91m
	XVgwpJp7vSTEhDpCztitq3xWdYeOXnJSNUfDwGYv5ynsapLqmamE/y+rlGevP5BZuS8mtbL2Lzs
	5NmT1ZZ8W9heRKMAkSg==
X-Received: by 2002:a05:7300:f498:b0:386:a716:916b with SMTP id 5a478bee46e88-386a7169544mr25174331eec.31.1795974764026;
        Sun, 29 Nov 2026 09:52:44 -0800 (PST)
Received: from asus-ux3405ca ([2400:9800:1fb:2697:73c:c835:c2f3:172f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385c6830815sm84200918eec.20.2026.11.29.09.52.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 09:52:43 -0800 (PST)
Date: Mon, 30 Nov 2026 00:52:39 +0700
From: Muhammad Huda Nugroho <mhudan21@gmail.com>
To: mani@kernel.org, jeff.hugo@oss.qualcomm.com
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] bus: mhi: host: pci_generic: Enlarge the generic
 Qualcomm IP_HW0 rings to 512
Message-ID: <20261129175239.Kyoce%mhudan21@gmail.com>
User-Agent: mail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

modem_qcom_v1_mhi_channels gives the hardware-accelerated IP_HW0 UL/DL
channels 128 ring descriptors. On a Quectel RG520N-EB (SDX6x) behind a
dual-core Cortex-A53 (IPQ5018) that is too shallow: under sustained
downlink the DL ring drains faster than mhi_net's delayed-work refill can
replenish it, the ring runs empty, and the modem's hardware DL engine then
stops for good - rx frozen, tx still flowing, link still up, and nothing
short of a modem reset recovers it. It wedged after 30-43k packets, a few
tens of MB.

Give the two channels 512 descriptors. 512 x 16-byte TRE is 8 KiB of ring
per direction, and the deeper ring absorbs the refill latency: the same
board now sustains 648 MB (450,768 rmnet packets at ~2.0k packets/s) with
no stall, no rx error and no drop, where it used to wedge an order of
magnitude earlier. The dedicated HW DL event ring (2048 entries) already
satisfies the "event ring >= 2x channel ring" rule.

512 is also what Qualcomm's own out-of-tree pcie_mhi driver uses
(NUM_MHI_IPA_IN/OUT_RING_ELEMENTS), and what two profiles in this file,
mhi_sierra_em919x and mhi_mv3x, already use for channels 100 and 101.

Note that the table is shared: mhi_qcom_sdx24_info, mhi_qcom_sdx55_info,
mhi_qcom_sdx65_info and mhi_qcom_sdx75_info all reference it, so every
generic Qualcomm modem matched to one of them gets the larger rings, not
just the RG520N-EB this was measured on. The cost is the extra 8 KiB of
coherent DMA per direction and per channel.

What has not been measured is a faster link: the testing above ran at
25-35 Mbps, and a link several times quicker could drain even a
512-descriptor ring within one worker delay.

Signed-off-by: Muhammad Huda Nugroho <mhudan21@gmail.com>
---
 drivers/bus/mhi/host/pci_generic.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/bus/mhi/host/pci_generic.c b/drivers/bus/mhi/host/pci_generic.c
index ca9ef4a..9635ab0 100644
--- a/drivers/bus/mhi/host/pci_generic.c
+++ b/drivers/bus/mhi/host/pci_generic.c
@@ -328,8 +328,8 @@ static const struct mhi_channel_config modem_qcom_v1_mhi_channels[] = {
 	MHI_CHANNEL_CONFIG_DL_FP(35, "FIREHOSE", 32, 0),
 	MHI_CHANNEL_CONFIG_UL(46, "IP_SW0", 64, 2),
 	MHI_CHANNEL_CONFIG_DL(47, "IP_SW0", 64, 3),
-	MHI_CHANNEL_CONFIG_HW_UL(100, "IP_HW0", 128, 4),
-	MHI_CHANNEL_CONFIG_HW_DL(101, "IP_HW0", 128, 5),
+	MHI_CHANNEL_CONFIG_HW_UL(100, "IP_HW0", 512, 4),
+	MHI_CHANNEL_CONFIG_HW_DL(101, "IP_HW0", 512, 5),
 };
 
 static struct mhi_event_config modem_qcom_v1_mhi_events[] = {
-- 
2.55.0

