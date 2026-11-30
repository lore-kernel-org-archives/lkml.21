Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028860;
	b=TD9rCoHKAF2GMj2QGp4YKz8MmFTqTke1f/WOp9ADJJeM4yKlFZqOXRdsxW2yhXb6AmHu
	 4i6PHFk/DwZcGK3TZP+0PcqhZGSe9Csj/qscUQ/s476GMsVHdekjOLPJ/ZfJpXSsFoRwV
	 2nNobsJ882EJ3j1Q11S6gVABEJhOHOkFWdhSR6c4xIaYW4aXE/vB+C+0nrJB9iCmr3kZk
	 P+zFxS8PbczpwDGbYUcgXLjhmWO1cyuc+iLc2yNakV5cbfYyEdSvHqcLigP6gaBM/8u/3
	 gyCp7SImEWm5TUYsfUMgS8pznubqa7tjJUbZWDg4562KcztQj2VCd/33VUIBjiQ65fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=daio6VLncmOOROsWLcw1j/D6nYYtkd123n9Lq6I6rBA=;
	b=QEqYFYIZJQO1ppKYPcgWjnZM+JJIf2kqf5Pl6QFK49I2KTGCtsUcf3yT6Y0yfnQsW/63
	 K/dfeTdigNZ/yyQRul5thkKQRsIuFsIMqojR81g5+1GUb5xBvdmvpeeUtJ0QHujbfeEag
	 nNDJFbqwp4GuZWJh9P9tWyuRM4qFik5PimU2csGa/pRFgNBwOerxOgp11+ANvI6bhY84u
	 /ZyIqoPEkhBkaX8JFZX1LoZt6sQsLqaino1t6lzfWxIVQXxDa/CXsdAqIH3bsz2nUES9X
	 h1eQfLYyFueyph2vFeOFQKEk4gxXqSs6FTrCJEgkAKdcazNfOc1kznCutmBqttmF0Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kqh1A96t;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A523606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:54:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A523606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kqh1A96t
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cde5a7d79b0so5188348a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028859; x=1796633659; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=daio6VLncmOOROsWLcw1j/D6nYYtkd123n9Lq6I6rBA=;
        b=kqh1A96tSusEZuv3ut1Hw2i/6A52fnAt6Gf+rJmvzokUqQRDRFv41fHO5rDlGtIMWa
         g1i5LbelepUx05POeIDWjoVZUHAZwEyI8lkM1NRN1UapZo4BKjObNCK40Z35LvlrZQ42
         8XBZNrcdwZav7pP0y9OiUHPaWEd3bzQLGT4ll0fEU5ylj9nXYyw7ov55O9YO7hoI/EMl
         CC2xuGk6iYgi1+3RaevBGdioidLT1M62CHm0iwMn217ELES8m7GN+c6kb0XJb6dZlzHz
         BhwKJUkqwc6f7NGKqXN9pnbHnHG3Og+u7BfNbraoQkLTFE93wnkasbT7YN/Ym3y3+09/
         jCMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028859; x=1796633659;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=daio6VLncmOOROsWLcw1j/D6nYYtkd123n9Lq6I6rBA=;
        b=cAAcaVDoWPd5IiYbTjeJ2T7wp9ysJmdyjovy13rF54HEd9IQ9SVY7cW6HWM4Iyu2hl
         gf7TgQqv2P9e9ivuUHgOf5xgXUMiw+B9X7WFYKVsTFb0WCgR8fUjRrJFjFZ8vR5RrG2O
         ak4hTk4eOX9xBn7mQDFVP/027F93L4CyobDtAwJEiwj8iuopF0IFIE+mqEZMCE9qvVVn
         n6keINItDjUHDTsMvHM1sklm2J53HZbrLVlCKPfgTTWbj9DZm0k6Wu3uG8E4CfWhVPYl
         UUkrn7JqEU9BqetEIsxr/df2lnb3zUGySvemgI/Z2AMY1C03SC35vz2qJVDnhLqiFFkF
         fE/g==
X-Forwarded-Encrypted: i=1; AL+hErGiVbfLreU4w15bbVy5/rCgqqoSkigbiqih8Qs8loPSvN18n5teZ7UhC96oBJBKY10DEfZ6058JbRtzQhg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+GfvyH+RImIaG7aSPwqmx8G4oODRdLRbrLI+hGEyUiMC/jhkaW
	lqzy93DNJmHbL60FNwF6a6h0Nr/f8NzW748Tq2KRZyFaqOaov0BPL3MP9GQ9okMx
X-Gm-Gg: AZFdTZd/QaMMjWa3uzuC+QljMuCWshJtBnMuc33V3C40IfhQ9VW2Wh69/PTgI2igK8u
	bxx95/LJ2egMDh/NooNB5Jqcj1Zsx/lUrSMOQQX/zIHu5ItFcA7HDoEafSP9wHAAH4zZvQzmRfy
	Ij7kNkyHSn36BPNVX8bdKV3fxr/KBhngTafr7C1D0bNoXVc4Kg6mEAGInjxdlTFOnaXmx8L5aor
	Dt556qi2tICPyfQnG2ySXqfN/8eEbnVh2uVzh6JbWojv4FhbLDmI/XQ3G7pIt71shqlcjp/3Z3d
	pb4FO+4PkWj7piTpBWNuNAEOtoWesfzlc0NOlK6MEbVTlXlIlH5LXdEmboeEuFrD2yrAKvZp4BZ
	mSDLXo7KJ++ek0YRDm1VbbdwVXRDo2NfOAZutChb2NQWbVuIpHrA1b/EpdjfTQyrjIqXgqg5uV0
	kzkua5TnTS+AaivE2lqkwaC64x+Rn1/Zy0egKU7zbC1ZsIXKhRsTFf0ZtJWJeKfVT98b+/FQOXK
	2qXRhcL1my7XAWl9yOZaFxtcc2OjH2eZ+y77SpW8KENxKQb8oT8JC0YOgeTIX2MpOblAwVDPN5r
	euGE8cvLLcOKeUeH7FF1Aw6OG7R7spJ94qHuTwwbBP09k+R6k9I89F5QOFmc29Lt2EmEb86M6o3
	F66MwHlVxq2bFB9jLIXDT3cbjmPNj3zDLR38yTLt6FzE=
X-Received: by 2002:a17:90b:3d4d:b0:3b0:9162:948e with SMTP id 98e67ed59e1d1-3b41c905a3dmr31577551a91.27.1796028859426;
        Mon, 30 Nov 2026 00:54:19 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad0b2c4sm51425418a91.4.2026.11.30.00.54.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:54:18 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: broonie@kernel.org,
	tiwai@suse.com
Cc: perex@perex.cz,
	shuah@kernel.org,
	linux-sound@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	HyeongJun An <sammiee5311@gmail.com>
Subject: [PATCH] selftests/alsa: Check that dB scaled controls are named Volume
Date: Mon, 30 Nov 2026 17:54:14 +0900
Message-ID: <20261130085414.1348615-1-sammiee5311@gmail.com>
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

control-names.rst gives Volume as the function of a control that sets
a gain, and new drivers keep naming such controls "... Gain" or
similar. mixer-test only checks the Switch suffix, so it does not
report them.

Fail the name test for a writeable integer control that has a dB scale
but does not end in " Volume". Read-only controls such as meters are
left alone.

Signed-off-by: HyeongJun An <sammiee5311@gmail.com>
---
I checked the control lists in recent mixer-test logs from the LAVA lab
at lava.sirena.org.uk (8 boards) against the drivers, and found none
that the new check would fail.

On a Dell Latitude 9420, "rt714 FU0C Boost" and "rt714 FU0E Boost" from
rt715-sdca now fail it. The other SDCA codec drivers name these controls
"... Boost Volume". Nothing else changes on that machine, and the channel
map controls, which have a TLV but no dB scale, still pass. The DMIC
Boost controls of the older rt715 driver would fail too, and
alsa-ucm-conf uses those names.

Tested there, and on HDA and snd-dummy with two user controls that have
a dB scale: "Injected Gain" fails and "Injected Volume" passes.

Prepared with Claude Code (Claude Opus 5.5).

 tools/testing/selftests/alsa/mixer-test.c | 25 +++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/tools/testing/selftests/alsa/mixer-test.c b/tools/testing/selftests/alsa/mixer-test.c
index 966ef83354b9..eabbe8dfd1c9 100644
--- a/tools/testing/selftests/alsa/mixer-test.c
+++ b/tools/testing/selftests/alsa/mixer-test.c
@@ -490,6 +490,21 @@ static bool strend(const char *haystack, const char *needle)
 	return strcmp(haystack + haystack_len - needle_len, needle) == 0;
 }
 
+static bool ctl_has_db_scale(struct ctl_data *ctl)
+{
+	unsigned int tlv[256];
+	long min, max;
+
+	if (!snd_ctl_elem_info_is_tlv_readable(ctl->info))
+		return false;
+	if (snd_ctl_elem_tlv_read(ctl->card->handle, ctl->id, tlv, sizeof(tlv)) < 0)
+		return false;
+
+	min = snd_ctl_elem_info_get_min(ctl->info);
+	max = snd_ctl_elem_info_get_max(ctl->info);
+	return snd_tlv_get_dB_range(tlv, min, max, &min, &max) == 0;
+}
+
 static void test_ctl_name(struct ctl_data *ctl)
 {
 	bool name_ok = true;
@@ -516,6 +531,16 @@ static void test_ctl_name(struct ctl_data *ctl)
 		}
 	}
 
+	/* Writeable integer controls with a dB scale should end in Volume */
+	if (snd_ctl_elem_info_get_type(ctl->info) == SND_CTL_ELEM_TYPE_INTEGER &&
+	    snd_ctl_elem_info_is_writable(ctl->info) && ctl_has_db_scale(ctl)) {
+		if (!strend(ctl->name, " Volume")) {
+			ksft_print_msg("%d.%d %s has a dB scale but is not a Volume\n",
+				       ctl->card->card, ctl->elem, ctl->name);
+			name_ok = false;
+		}
+	}
+
 	ksft_test_result(name_ok, "name.%s.%d\n",
 			 ctl->card->card_name, ctl->elem);
 }
-- 
2.43.0

