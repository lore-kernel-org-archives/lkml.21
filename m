Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196747;
	b=l+oU61/JUuWc0l9i2n963+UwvUEfRj2frD7EVxk4TN+ZDKPK1dffyDo5/6qblAnGkfQu
	 nUQe/C9rP0M+aVwPpzWkj5NLwaneyTDUyNwwKK5s5262SoVUylVh5aiIfMd0blU0o66im
	 FTAp9X7xrq1kS4/ijDXGpZDoeU0GoUKCuYAvkqHvEeqekGJX3qv6TRrdJY6Dh2ouooupF
	 Kpxa/DOMZJxBP8UUNuKolhkwBeQGqj9ScaFvk6k4cNsq0t6lr5yqJw73mSvRRd36A+aL5
	 e24OkF8aT5LdNIBj3IlDS3LOGXoGPfbsa4IHEDj/lL3JdZySRPGgzT8tCaYlfjM2sVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/GM/4TFxy02urJ2Xjd6am6QVUSI6LeeUKzuxqWyuuJE=;
	b=kwfiZIpNL1AN8qKwkopOtZtpL+tcZPLa/QDDMFsfPiGDLxlSk1mXba9eHWv3gFFRuXSI
	 XOBuANsCI3bN1TWmlCOInJLmmb6q4tp5mT1Nvh3EOXP8E4qHvIHrxInJr5ggA8vcQZFYA
	 +qGZs4bcnuivoY2muOdqYgKCTV6AS2JXcMTfGY6rQoVfCEUdxplpzcFIX8spUAL+JSdoP
	 f//XeH6BBk62MizGbkbMXDnvi+ZFBknxqezbiUX0Cfah23RT9JzFevhQfGxDYP8wgg5QF
	 tvxsN/5LZnC3agNnBh5DzxSj7jlYCQikCV4llv0puFV2X2DeGDlTpKV4mJhZF1Eg7wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Imj84kxS;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 987A8606A334
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 07:32:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 987A8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Imj84kxS
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8d2d4cdb478so2724561b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 23:32:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796196746; x=1796801546; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/GM/4TFxy02urJ2Xjd6am6QVUSI6LeeUKzuxqWyuuJE=;
        b=Imj84kxSLu+/uXPLysLQHENGA8aNPO9aWutQMAPeZg1GMLWeAgI0GnsDLUulL5cSzR
         0L7rAVwmCupTQce0110Bq91iR9pmue+sA61+fMQAz6Ld6Sgav/gMeh1x3W2VwlETouZ4
         Z4ws76RoLy6HCuFzBgc07GYwaElnJQMqTA2lrpqcPlMwXA0fL/HcfRaXzJMH+Mcg0iX7
         8NjsjY88182X3amWO/Ro3sCAt5mAEyhkr0zGwD1o9HgrgSQELuFmXsJviOtjfIMsagdz
         QDj4aTEy6QUFXGpRAAkNs3JBVgyJEZoVcbTlX1Xxf1Go3NwANyDHXIrvdP5Ce6GrQ0T7
         5KcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196746; x=1796801546;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/GM/4TFxy02urJ2Xjd6am6QVUSI6LeeUKzuxqWyuuJE=;
        b=rHymdr2wpZ4XWvXP/f54FBC0learNzlgqsIcfkpJTe2Z0kewfCUtYvT9rBgiu/8Ah4
         y3fqKCwN2YsII3DkkzbWIR/ccvzeoktyHpfJZpnddl/cM7w/tJ8PoXkKSajtmmyVX7C4
         OKCIZoxWuL3E0mV5SxEl/Nqe9RdKKj2pjQOjbAFCm8bXFdgIOfAVUQ+JN9oIDEuMegx6
         xoxIKHopLnPI1PdT7JlMmnzZN1qT7tbUvg0Cv8Rs7ISa+6Nvbf/UliPhd2TSQAuIGu/1
         flveCxE2tIz+oWc6bdjKmAEIvZsKCdsaWQa76fmumQhTYdQCJ2tuxoKS6bYSpIdRUOet
         71vA==
X-Forwarded-Encrypted: i=1; AL+hErHQUILNv+dnjTC2910qVM29Ht5CqKkzh6ZTguO3WvD76Zjcl2c2AUuKmKobdB5TNYMKCf5Kp/CextsHyJQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/oMOemE4m4MEw7p26L7fUGxIMxar3N+8vuFMdMinFFDjPGhDlS
	VQqBwjUfIGzZDznYaNG7MaL8bu/gFVsXU/ZvoiE2FIpHAD6m6aambB5F
X-Gm-Gg: AZFdTZewBW2qwZ3GAaluif72tLBhn90Vljg/U0VtZIhaoAsc6xgEXiSIGDLx2VWA37b
	u76AvUI3wxWjziFZLN5xECrVQ57iOSCN6ni4GPHBtZBrpoEWi0k+hDwnanGe1uJycpy6wqbEROD
	hKTSC5amx+J1D5sNaLLt/7MUMzA8Xi6ddXH7Bodhki6X04u4rOTDGIPRDmn05FODk2K7YG89a/2
	Fi+1VbICS28rfmVdfAOH+qERlbdfIw+ubsomVtVtMIFbubYlFFquzARkdsDuY/B4hQuVQlUgOBf
	M+3KunhXcMtOu7U8jJPC9zsENZnZc9JM0aDgu/7OYmfDlox5Nef4fWAIjbj6Po9Ph8LnJ/9JV2t
	uEE16JQiMSaQjU1uSnBVhObSKOZtd/I3ZUXypc6gUeuEDfWXzDkvWwy4Nt35z+KRqOAtUbgB7ZY
	3/z+MbSkJZRPID4HSSv5w2DdDrIZ0OCCYZbTdB6o7VGr1OY9GdFw3W/JcfKQbT+C85/gBGhfFb7
	hSgQscUlHt23HTw8sSnye69XA2okcg79a3HKQtssgOP9iaLSXhboQOAcB/r/YdLO58zRbvJtag2
	rO/Aqvf8Z4RH3aoOstUMTILcahh7jyHf9Kxt3HLJJdP3gJJ3qd9doljRUdVsnBTQKiCTk5PcTH3
	HyaL1Cg1x68UPfO93j+VJ9iPkbIOs4NLzbGr0GXMr
X-Received: by 2002:a05:6a00:3c88:b0:8c7:c13f:9ad8 with SMTP id d2e1a72fcca58-8c87c85ef62mr35621994b3a.30.1796196745804;
        Tue, 01 Dec 2026 23:32:25 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87392d408sm21170107b3a.44.2026.12.01.23.32.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:32:25 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Mark Brown <broonie@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-sound@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	HyeongJun An <sammiee5311@gmail.com>
Subject: [PATCH 0/4] ALSA: seq: ump: Fix a program change and test more conversions
Date: Wed,  2 Dec 2026 16:32:11 +0900
Message-ID: <20261202073215.2588603-1-sammiee5311@gmail.com>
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

While adding tests for the sequencer UMP conversion of program changes,
SysEx and system messages, I found that a MIDI 2.0 program change with
a bank reaches a UMP MIDI 1.0 client with the bank LSB still in its
reserved byte. Patch 1 fixes it.

Patches 2-4 extend seq-ump-test. The tests cover conversions that
earlier commits fixed, and reverting any of the commits they name makes
at least one of them fail. ump_midi2_to_midi1_program in patch 2 also
needs patch 1. All 38 tests pass on sound/for-next with patch 1, run
under QEMU.

Prepared with Claude Code (Claude Opus 5.5).

HyeongJun An (4):
  ALSA: seq: ump: Don't leave the bank LSB in a MIDI 1.0 program change
  selftests/alsa: Test the sequencer UMP bank and program change
    conversion
  selftests/alsa: Test the sequencer UMP SysEx conversion
  selftests/alsa: Test the sequencer UMP system message conversion

 sound/core/seq/seq_ump_convert.c            |   1 +
 tools/testing/selftests/alsa/seq-ump-test.c | 159 +++++++++++++++++++-
 2 files changed, 158 insertions(+), 2 deletions(-)

-- 
2.43.0

