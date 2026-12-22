Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797961932;
	b=jeUcWNWwNWQJxxbOQsvvZKFA6tBVs5F4Co9mEDw9fmnTctqbY6q9S3rpCBUu45boN72I
	 477Ur+cIaMWkhEl/ynZTU/FsJdl8DtNcRJSOIL5p4DLfvkyJgqss2vwNFBO/xXKIcm3BX
	 NpJpK0baLekQdv7spQoSnHWExWEwlYVnSRotPI0+6HGeRNj8Xl6lOayrHk8LemyGk7a3l
	 0xVNpLqm/GOlm7HmCxsfJy3jAGqKQMpzlhSX+ABb/2qEn61rGLJVOhLApBui/ot9cJfbb
	 iJxsaoqFlL2n70fucd1o6f+e0Rl1dLIGzKmzfaNlS9URVdn6deQlNu++l1uG9bSQFfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797961932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l6FmKMUtgUawNSLO+lhHhgEQ9rN/tcUX8TkqUhBdlvc=;
	b=n35SxaFUuy13MFUX5ABmKf742f3iDLCoM6mtnbwa5YbohRBjqrpI47me/qiludVkKV3u
	 59nhjKsCSfd/OEiOfbUAOebrS0rfh1bdoDD9d0lmkqgVFj5nGeSDZpfAL5T7iZx9EDKUt
	 19wQBN7nl6fuJh2fX6/UZ5CLaCvit4N7go2p9h0wPHmBFd/g5+y3l9NIcGMnG/hfW6p3o
	 idYUms0m6zjHNDk9HHNRR1RMN5MH8hiLON7DIgTXLiGuD7hbnigga8Xk9AYZfc+cdeRg+
	 S+a8IK11XvQnuf8JGm88llUwrWtqnV4q3wHIRof0svKtEpTH5lc6/jLCAbxoadlI1Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dmIN4Zzr;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4040606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:52:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4040606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dmIN4Zzr
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-3117f9b9e64so75465eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:52:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797961931; x=1798566731; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l6FmKMUtgUawNSLO+lhHhgEQ9rN/tcUX8TkqUhBdlvc=;
        b=dmIN4Zzrn3pGKebrDr0lmGv2Zu/EB6AhIheNhPAIPTXaygJb6b96A6ugUfmfEFKWvs
         o5otCpRXl4iOXWfhCNScNB/4zhj35YdVLIeIs8rqQ1z3Nj/L8z5mSSkE8TbcrzmuOiPi
         1w3FZmaZ35DKOlqAHFt5UTt4NvIajD0/sOOjhP/zEzXAoo+JDQ6SmeQarJSUi0FKYF6z
         uHetFxHJs8NlGngY1JnAFAPDACrpNOWNGnvGs9EeV7ZgNWLCjp1qR7XQHY/E6G3Kv7B1
         VK71VtE6dGDJrfaCNmvvj8XDwBgrjZbzzZ5LpSKEOB5lSZH42aXssVcBf0bm+ZRJ/ipT
         1XKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797961931; x=1798566731;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l6FmKMUtgUawNSLO+lhHhgEQ9rN/tcUX8TkqUhBdlvc=;
        b=c2PzhhwCxnntU20UKfI9ZWB0CmDpqKVRFqNUpngg5DHK/4xuim6ATbcXyU71xLxNPh
         XGvh9XSOl1cqp5rpAwFcsVeuzhYdnCm4rlO7zzsO3ebbBt8Qnkuy+mY2opBMjCXmj/Mj
         vl64uHFHI1WcEAe6J90JlMucHImCk/blWqGm/+7eBX6+lXr8/U8anhW9092DTYXIotHH
         QJc/LpbqCrtCMwmKW+8Gvv80b7p55+hcsoiavd7j6iauoIgFo8YjZcEvzqHsCWbzm7HT
         +0kbannsvmtwTRRH+DIjjHejJvuPWUE+B3vBZvkNnm42wfEfumExzOkFod2M/PLcXYFa
         P6oQ==
X-Forwarded-Encrypted: i=1; AL+hErEGvDUcpT/+sy6mQCij5YNCKkot/U8LAdsJcY2fiTWvNuiDhipkCzzzSqTwEgXZOBVCK+w8C8dvLO2kfqY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPuA6iJwUUSY6Bea3+k62ixqAhQ0Y0MIVevICAnZn5LMqVYf/7
	5/VDPPnINFdZRcJQetvWtCv0wVzywfeKYr//ptp9wDXCZdS68phjdr4=
X-Gm-Gg: AZFdTZeN7H0tp71qmXgeK5VozQO6YhdRDc8mz3R/kBxtp1T0p1gcSF1sxhBdyKGsgXn
	GChGSxYRkaXUrXQKzP5RrkuEMlljRWpxNoxhOntNsBTT+wWlioCqTaucWmyB8EOe/JRdHtQx5ms
	kHXmZv8KHNL9lfyGG9g7SSQskDEvm/1xpuSDJG5hqPg/8tcGa2VcRgvHLGVqnVCAQkVsr0+0OzS
	UKBVHFndoGQHRBbds8RD2PcCo0oFWdmaWND7ScrHGZliEfHCtGD9drZkNatofdN41+9ryBNlVpu
	iNDDu82cF3hAjmx/F+6DFRf1dfrKNn9wwiJNfXRx0lhIwi3ZeArcd7Ml4FTUpVMmkm8Eqftv/+s
	IXR5O10tUGV4t6W9U69adDVup6jVDg9280TzXchTSMm/QBepKr0W6Fn7ueAzPVbHWM0bI+JOx8p
	cnp3H1jbeu6UHIQ8Y252/7S6MBZ/A/1OguIGSCx3LBQpxYszVh58Q5IkmIrBAydtFJOdnSN9Bh+
	YoFOABaHNvt/Smb30ILVhLDFjHqjcebn3Z3lHIb++Tkeetq4tyFt622K4c6vM3EJBWnDlzUeUug
	RtLHLpiz94OAYmXxG6/v1ymM/u/bEY5Whu3KxoKe/w==
X-Received: by 2002:a05:7300:6d22:b0:38a:cb9a:8a8a with SMTP id 5a478bee46e88-38b278ae65fmr4108521eec.3.1797961930730;
        Tue, 22 Dec 2026 09:52:10 -0800 (PST)
Received: from localhost ([2a09:bac1:36a0:40::2a5:84])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm9441980eec.15.2026.12.22.09.52.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:52:10 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: Harry Wentland <harry.wentland@amd.com>,
	Leo Li <sunpeng.li@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Rodrigo Siqueira <siqueira@igalia.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Alex Hung <alex.hung@amd.com>,
	Takashi Iwai <tiwai@suse.de>,
	Fangzhi Zuo <Jerry.Zuo@amd.com>,
	Simon Ser <contact@emersion.fr>,
	Daniel Stone <daniels@collabora.com>,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH 3/4] drm/amd/display: Fix uninitialized read in get_conv_frl_bw()
Date: Tue, 22 Dec 2026 23:19:26 +0530
Message-ID: <20261222175049.1212607-4-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222175049.1212607-1-muralikrishna2444b@gmail.com>
References: <20261222175049.1212607-1-muralikrishna2444b@gmail.com>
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

get_conv_frl_bw() only writes its two outputs when it finds an FRL sink
behind a converter, but always reads one of them back for its return
value. compute_mst_dsc_configs_for_link() passes in uninitialized
variables, so for any other sink the return value depends on stack
contents.

This has no visible effect today, because the caller also checks
dsc_dec_caps.is_frl, which is not set for MST sinks. But the variables
are also reused for each stream, so an FRL sink's values could later be
applied to the next stream.

Set both outputs to 0 first.

Tested with KUnit. Not tested on AMD hardware.

Fixes: 5c9b8b27a883 ("drm/amd/display: Tie FRL support into amdgpu_dm")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-04300f5e-3be1-4eaf-ab02-d1aa2df32bb9
Signed-off-by: Murali Krishna <muralikrishna2444b@gmail.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
index 84d913b292111..6b5875ae37c23 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
@@ -1243,6 +1243,9 @@ STATIC_IFN_KUNIT bool get_conv_frl_bw(struct amdgpu_dm_connector *aconnector,
 	unsigned int max_sink_bw_in_kbps = 0;
 	unsigned int dsc_max_sink_bw_in_kbps = 0;
 
+	*bw_in_kbps = 0;
+	*dsc_bw_in_kbps = 0;
+
 	if (aconnector->dc_sink &&
 	    aconnector->dc_link->dc->caps.dp_hdmi21_pcon_support &&
 	    aconnector->mst_downstream_port_caps.bytes.byte0.bits.DWN_STRM_PORTX_TYPE == DOWN_STREAM_DETAILED_HDMI) {
-- 
2.43.0

