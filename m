Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375125;
	b=g+YNfUDCknrShMhoGcwQq5ZWL8cLCOskvxcKCVKV/ZGR0i4gYhxq1fzsUY3e1ZenrJQb
	 uBMgf0RUyXRUHEu0wgEVj7PrNXPI+nFgc3e5DKxXCE7DK3vkk+sqtZH8Wx/GeR+qrnUuv
	 QtIzXjGviS6Ntp0GiPpqJfhNMC+dHNwQ5lUtvjhkTNSvw/YVgtkb1jAVYH1Vw+aWPqgsh
	 AhWjgN40DPAUCz399qgq2YOFaKodDUNVcUtYLlbUDZeZ7eOgldYuZhGtzmpun6BcAUqUj
	 He9L6Gv79riGZj5i2+/jPUnpoBED0CbO4SnQlg4vniOvjWKjWBBJywAx3fANLgsBqHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5Din56Bd59oG4t85R7MamUMBlmctptNNQUe6rqkwsUQ=;
	b=qnePSBtFqpylhFHZ7wEjSGyqkZmdL8fNyfyGsUjVf8cYCAMZyHWymhOvB/9SvWg0sX0O
	 PSSBO4wVmI6xZPUfBZhc2FwfOxM+LaEkP4AsNTMd1kGlRnDdBHilWw/VEFhofs8sEhFpH
	 V32DMKoIoBd0lORm+RHOusa6Oy3XyPmWn+UwVGJsvsrCkPELt7Kjakx+/4P0i4oeU7G4H
	 8HpD6D35qkHx6KKzkNayL+847WMR5l6PPMCtnE5quYonsVgQXJM+it8lRvsB409lMTkZ1
	 vPVWQlJvO4FkjyX7IAYg+SoKekhOtWlyNULodo/qPqto2Reo9nlvdnngA1Ll1jswLxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HQ9j8BZ3;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AA83606A685
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 09:05:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AA83606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HQ9j8BZ3
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3874cf7625cso838113eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 01:05:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796375124; x=1796979924; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Din56Bd59oG4t85R7MamUMBlmctptNNQUe6rqkwsUQ=;
        b=HQ9j8BZ3Bna8J9GvHvQSfIC0MAsGpiAXLkEjEQwmiEnOFNfw7L+lh30sp/IN3YJwAz
         TL2uu7XnE4aCXUjvGzJ0bdeq8lSgGabSNce86UdHzKsw4+KmpLBkyrHiFEBUo6m4P28n
         AicmcDv9vy5wMdpQKuCLrQjcGrkcIp8/hW0cpQsDKWZL4E09xwa7hsv3YosuduZYSdOL
         D4HnV++2k0NY0Mb6h+z1LFpFfx+YoeJCpXG+n3OID1LIqzT4GqDGqrvhEntjZpOqY4DZ
         hnlp1F+dLiyoGct/OwsXaY5kgOxWGpc9rIAd1tVEI0jRRhy1G7WT6sksgwox4+dtcBKy
         xWPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796375124; x=1796979924;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5Din56Bd59oG4t85R7MamUMBlmctptNNQUe6rqkwsUQ=;
        b=vSAWBCcKJ/BC/uHH9TvlCu214nghiG59Cjtt5Wk80b6KOB/eHAlsPZnZRAMjwlz6UP
         CeOcx/N5FQ8alhCsI/2KJ5wrN5/1UDyPQAuuLVkMHBjLC3w6hxMFpZjc53sx03pIQqxr
         9XrrL7VgfZCJVwMbpzkuE7RutZTbXmdVJ3ZaZEUKV07L6DaN+AGmif5HVM1HjfAlcCcR
         I1U5CxFEiVxt7yBmde9LMNGfUFLd3VaeNRBCMvqVlg9jRvxcUWl6USR+xTalScjxhjdH
         B/fNSrrnQ6H8SKSo+zmss+hdOZVO/dTwI3SP2igOk5OOTPCmz/fRXQTkRsa4UR/4jDSr
         nrtw==
X-Gm-Message-State: APuU4Z8Dez7B37RVpDSK2cXAkgQ70P1xFwTJo2e2+g6KBwgVDP6m/QCs
	8oFBjJO7xEYfjifwwzG+b950GNBe1Qt/lQgyiAQUT5HyeReqD+xtlyO1
X-Gm-Gg: AZFdTZdjXFPYmaq0lpfihPYERaWM+vKCFSeYEFuCzhs7yhAtxa/Kkhg+AS5MIG7BmEu
	1rE7sv/sGEc2OlZi7bNTgsl6SC7wc5ZCPE+rn4sewGXxwdskGsD8LoBoJ6JhPg/ZWKDw/aUQSHt
	G5QijwFWGzEaBNEv2FLsR46ZL/8A8NdULyg1cZes9x8czBtqstN5W8zS9n04HgOoSfd07k/xXGq
	zgeXxhG1OdEC7B9OYvUG2bVD0uW0C1kzTFHvxINqxlFWIoTRcB46CwmnWr7/p55sBLcQ4O/f06j
	kN1fJPpiRBelSPQk2iJvOuZDlafuwY22bpz9bkK1QfZ2AEWc/ilnjZDmC452aFKEK6zB95OR50A
	MMonzbxp2LH6ACKNGdDG1GgZcqJu6F3+tUa714Y96gQiVdbDTabNXrayZHvbys/sqgJ2MF+g8LX
	kNHIYzZz1BbnKY5X4OkdhwC3T21Zqcef5hKGPtHEWxZC9d2Jp4TqyY4TTNmGKQb8qROE+zxPBzG
	vLq4aF1P5LbOSD09RKbfDpMz45sEWMKHe5hPcgJwUivstN4SHNMhShRGNPXDrrovD/X/i9xxVRQ
	Yee8Dk9u8/rrLUp+7YZYqS964XRixSdmE5EXu9Nh+HaHnJ15nfdb
X-Received: by 2002:a05:693c:830d:b0:386:c4bd:7ff0 with SMTP id 5a478bee46e88-3875212957fmr1453635eec.13.1796375123986;
        Fri, 04 Dec 2026 01:05:23 -0800 (PST)
Received: from localhost.localdomain ([103.149.158.169])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm8639193eec.7.2026.12.04.01.05.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:05:23 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: sreekuttan2156239@gmail.com,
	perex@perex.cz,
	tiwai@suse.de
Cc: linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org
Subject: [PATCH v2] ALSA: hda: Reset jack_detect on failure
Date: Fri,  4 Dec 2026 09:03:00 +0000
Message-ID: <20261204090300.3099-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204074922.2913-1-sreekuttan2156239@gmail.com>
References: <20261204074922.2913-1-sreekuttan2156239@gmail.com>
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

Reset jack_detect to 0 when enabling jack
detection fails.

This allows a later call to try enabling
jack detection again.

Fixes: 01a61e12b460 ("ALSA: hda - Create jack-detection kcontrols")
Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
v2:
 - Add Fixes Trailer.

 sound/hda/common/jack.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/sound/hda/common/jack.c b/sound/hda/common/jack.c
index 6b8aa1a6c008..9fda0bdd97e9 100644
--- a/sound/hda/common/jack.c
+++ b/sound/hda/common/jack.c
@@ -364,8 +364,10 @@ snd_hda_jack_detect_enable_callback_mst(struct hda_codec *codec, hda_nid_t nid,
 	err = snd_hda_codec_write_cache(codec, nid, 0,
 					 AC_VERB_SET_UNSOLICITED_ENABLE,
 					 AC_USRSP_EN | jack->tag);
-	if (err < 0)
+	if (err < 0) {
+		jack->jack_detect = 0;
 		return ERR_PTR(err);
+	}
 	return callback;
 }
 EXPORT_SYMBOL_GPL(snd_hda_jack_detect_enable_callback_mst);
-- 
2.55.0

