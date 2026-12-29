Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798543848;
	b=TYBMbU/ehmbsIul/iEDgcEineQB30n+Q3A2glOeJ58Sf2et7KURAtMnc0lCqrbAc1r29
	 HXSE2QdmEGhVaIdh+hVVZ0Kv8PHj2HRYq2RmywBcIAWzbiF4+ZywkCTxJTO9ckJjbTQfj
	 /dfTkxkuLUX5MGpnWgFj6V79T6GmcvLzjIxtqHhOabYThvsE3ZnERzXwmny3IyBu82ePt
	 q8AZlssV1NlNLoF4x6kazPFhrX8dB6+cXRHe/AkuQ/VV5uCNuWssg/z5YizwxbcretdTq
	 /ell+TZfdbn3GG36nffDsIRwl6zlFwjUcuobu2Ufq5SXY2KBZfDXvTtEIhDvzDmAiwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CZDGfecyoSQ6PrLKt/zIJam2hg14g7CTWhkyBdk0/8o=;
	b=oww1vWRP9+sAlH1RWkHrY5g9loMN0BT4CxF/CnA2PtLDDHFWnLQ3qExat7dwOPiBpUbW
	 PfRwvR1IUpNUYbzBUKX4XvcY3x1EmUB2kIpTqXdlB8wU/jrcBw9lU+K4gj5vyy+/mzsoo
	 7+1oGurPHGmocvJPQnZQn9XZ55XLpTHydCfC7w+2qaHhgChEIvq6B6yq54nE5oZgI0+BO
	 XILnS1EmnphPTqUuQNuTZ5SeJIyjWmkYudSZyih5fP5pK9crtKwQuU3MRWRcJGijBv8p6
	 pgw4cieiOONgLMyutdqJORYP+3VBKdjm2cuYiOdV2AsWU/ozF5/XDjbxCNNNKgJfTgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L6wa4VVy;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 566F6606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 11:30:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 566F6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L6wa4VVy
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so2832371b3a.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 03:30:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798543848; x=1799148648; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZDGfecyoSQ6PrLKt/zIJam2hg14g7CTWhkyBdk0/8o=;
        b=L6wa4VVyqhn/te+SRWywlcbat4pdEfJkyOtypiwOibbPk1M63WwS2obITApG9KDSfg
         7qxx7h2ugVidpyXw6XkzY1LhRzWYTgwnHKIa3w4WujFm1vfX78bnHmMhqLmy8bw/Sh1z
         N+Vos19wQnmUwjp2rXP/3C9+7TeNa9FV4Vg0wVp7riNvGmBwLvfLflblvo7K8TZP33gX
         3tvRX8SzwW3pTFFkXNkn7lmUSss5drqUuMYReEEjeodZhDaY4PMBDywu+d7AtKZ//qOG
         KJdDpDVXhbRCRpgX7bF+7lYE5ykE94oR5vbva43vZOE3z2G7vMgmJcr22kJu1BCo83bu
         xfOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798543848; x=1799148648;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CZDGfecyoSQ6PrLKt/zIJam2hg14g7CTWhkyBdk0/8o=;
        b=K4+tXd/OnXnsTFMXzJoCz09bKmdzuNPg+1v9iVJG8OvdFFYVjaW57M45thVAP6DamF
         EV3n/XAUT+mTu5BNjkNKA13iVbyCSmfiCYT9igYNsUak7I8mukmZs9TMgugJg+HU33pH
         M6FwlvS52H9V+nHvu/JuCjIFcL3dbUoeeJWoMwq7KH/SlEgw38BUJL9yMLayClpojn88
         lEwgpMbC09B3f2eWsL3FmOCgygqnJVj8N11COmspcdlanaRUGuFF/pF2ADzKpwa5GU/y
         mqgclETBOA3FyNZHrrT24XvjgwydixDnNuLJ/JrC/qtw64DTd+jAexpyLIrh1F8AamfX
         En4Q==
X-Forwarded-Encrypted: i=1; AL+hErF1XXnHTPQ9uOST6vb8wZ3NgmGWOmpdKa6BSQEHZEd35HowZksQsuM9a6ZytJIPUqBSfLpA/c+7fPfE3A4=@vger.kernel.org
X-Gm-Message-State: AB4q+uELp3qG/MYH0OJbhuOCLcirIar4aa5b1IsPWCA52D2JJ8dG0Ji7
	4+OjFmgfTUA7+gEWmZZT0N+oXU5AMneEPIYFGx3mzFxg6dGDDP43z69G
X-Gm-Gg: AZFdTZfrntJ9w0uP9NGRKRsuk7xe3A+GJBWy5ZjPjeGGkT97YvcxSXf2vP24Exz/ZGK
	fQP2wBvKB/8FqoyJQQ8FMEEfRu5fCJpqbZhJo9jr/AxzW5FXI2WTxtDbN0YkIlPr7J2SjUa1GD8
	zAQykxbC1oqfQmjcawrZxJeBJntilMh6tfMUGlOH2Tdm+Hldw1UTLyPekWtvVvATRmjuRdBPhWD
	FMLQNR2net96BzCX09yJtNYRaGZ2WCyQOYOaKFrBtSSTLp0ig+hUuso4pUxJKlYK5u3HbgecTnc
	FslkUI2txSlCi+w0Fgyp6PbFJeBJdOjASvrDswfDr7I2Oz/u9UyHj5rxEzzD3WcNG6aefW1rt26
	+keaKnFR5W7sSZSbv6PpyCehxBcQuJbpRil2mqe2alUhEwR73+LFzqFyMU/LTj8o4XMzCBzf2ni
	bf5x7gPENWEt838oCFUmKlVV+AzAYuMRzGlgtZaBnYyCSTcVDLAGs3h4QPJur/PLA2CGilwgwcD
	ozbk6ccQm4xFCJHKQF5Gpa8nly0EZEjmq6EDNLJivE9oYU4DRpAI+K9oevmX1AbliL5fCNio3tf
	/VIkMCV2yWbyiwUGZG1qIdavWpTPklX3VX1qWwCE7/OwcEWtR/mGXfHFcECoXQhgcEEf/XBK9OX
	zF3y5R1hnVHG9ndc70xmPV9ieADg6plVcPkWvhyPTALoEvLIiEvlJ3/mCDaiPDHJFuei59IlpNY
	cTkIbjvKA=
X-Received: by 2002:a05:6a00:4654:b0:8df:869e:a6d7 with SMTP id d2e1a72fcca58-8f274da6468mr20099358b3a.17.1798543847557;
        Tue, 29 Dec 2026 03:30:47 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b276sm22244495b3a.20.2026.12.29.03.30.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:30:47 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	=?UTF-8?q?Amadeusz=20S=C5=82awi=C5=84ski?= <amade@asmblr.net>,
	David Gow <david@davidgow.net>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	HyeongJun An <sammiee5311@gmail.com>
Subject: [PATCH] ASoC: topology-test: Fix the platform name
Date: Tue, 29 Dec 2026 20:30:39 +0900
Message-ID: <20261229113039.1090383-1-sammiee5311@gmail.com>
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

KUnit names a device "<test>.<name>", so the platform name in the DAI
link does not match the test component. The card is never bound and the
component is never probed. All 11 tests pass without calling
snd_soc_tplg_component_load().

Take the platform name from the device.

Fixes: e57cdff0ddc4 ("ASoC: topology: Replace fake root_device with kunit_device in tests")
Signed-off-by: HyeongJun An <sammiee5311@gmail.com>
---
With this patch the component is probed in all 11 tests, and they still
pass (kunit.py, x86_64, KASAN and lockdep). When I drop the magic check
from soc_tplg_valid_header(), the bad_magic test now fails. Before this
patch it still passed.

Before e57cdff0ddc4 only the reload_card test got that far. The other
ten register the card first, and a deferred card is bound later only
since 42d99857d6f0 ("ASoC: core: Move all users to deferrable card
binding").

I prepared this with Claude Code.

 sound/soc/soc-topology-test.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/sound/soc/soc-topology-test.c b/sound/soc/soc-topology-test.c
index 8df845a196fe8..2ea9a81c0dc74 100644
--- a/sound/soc/soc-topology-test.c
+++ b/sound/soc/soc-topology-test.c
@@ -22,6 +22,8 @@
  */
 static struct device *test_dev;
 
+SND_SOC_DAILINK_DEF(platform, DAILINK_COMP_ARRAY(COMP_EMPTY()));
+
 static int snd_soc_tplg_test_init(struct kunit *test)
 {
 	struct device *dev;
@@ -33,6 +35,9 @@ static int snd_soc_tplg_test_init(struct kunit *test)
 	if (!test_dev)
 		return -ENODEV;
 
+	/* KUnit puts the test name in front of the device name */
+	platform[0].name = dev_name(test_dev);
+
 	return 0;
 }
 
@@ -79,8 +84,6 @@ static void d_remove(struct snd_soc_component *component)
  */
 SND_SOC_DAILINK_DEF(dummy, DAILINK_COMP_ARRAY(COMP_DUMMY()));
 
-SND_SOC_DAILINK_DEF(platform, DAILINK_COMP_ARRAY(COMP_PLATFORM("sound-soc-topology-test")));
-
 static struct snd_soc_dai_link kunit_dai_links[] = {
 	{
 		.name = "KUNIT Audio Port",
-- 
2.43.0

