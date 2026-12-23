Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798054220;
	b=U6YgJcx6ipFjrSHS/Bl10OEodzxFvnjZirBrDMBCzD0YU9urYipx99NI16WxpIqEPdhv
	 akaVy0VqDQnz7trkyGYiabGMiMkCb8zs67TrOR4MVLoW8hvKL8/orZMfvc+cHtOIKtZzQ
	 EppdOMWMMlEfK/lqNxAEObnTxVN9YBky7bopwCQsvfabAd7RgRcIDJostHWsApSMm4x0m
	 61Ae7IbbHPI6l9geqcRmlDsw2aXhhAo189mKwwiLd+O7yztgBru+IwPWEqhzHBbVLGk9J
	 prLjaX67uoNYZucSoj5MHtle13TIcOGunB1LTM5niAYYe1/gHMzANqSJZ/5PIxq2SBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798054220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g19QTrHPRXSlP9qy+JkrH/1rHQMAUtK77JY3qITeSs0=;
	b=OaeiCb9iPD4fk9Fexh1S9QuXVdFkiKA/iZxWCjb0ZMLohxCVOMUwFOdYjW022mVRyGYc
	 DFJphV5FofSGib1WXb1/6vwsPswF9KPLD8vxaQzRNQmtrX0ZS5dyWgB48K9KQy1oTduaS
	 N9HApgDSNr8Hzw6UVROV2TQkvihFYBlXIcJAa2y3hgL64CCb6MkYIV+kuWcnqtqTqZhqd
	 2VSVe4Z4pomdNiQ121Z69wJKiLOb1pg4xH3DjM+AS1E7ZUrx11/XM2dyWfg2r3bp7Wsmn
	 JA9lC2DktA5iy/NCr/3iRHyf620yo5+sYgFbilxn6KVn9KACrP0XSYr3hjy6jICI5jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kxGmw1cR;
	arc=none smtp.remote-ip=74.125.231.201
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D73B606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 19:30:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D73B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kxGmw1cR
Received: by mail-oi2-f9.google.com with SMTP id 5614622812f47-4f61e12e8e0so170060b6e.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:30:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798054219; x=1798659019; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g19QTrHPRXSlP9qy+JkrH/1rHQMAUtK77JY3qITeSs0=;
        b=kxGmw1cRTpUkyhbTwn4vywpNuDuuvxQVtDfYokNqWxO8JoMOHfg0zAdcjbUj4KC6L8
         3vw2uQzwpXOkB8PHfpXdP43udgpZXiFlCCqTd2rhSFqf/alKD5pcQlVTuqN4WBDwYFRF
         z2jq3lmHqpZ5EKcEjPVriaLNjVNYYo2jsIsZc16r3VjdYcNkRDnep9bfTkWBxhJx09IU
         IttAKXWiL8+tBFB6odUcWOpo+pfCihERVlRhPgqdsPstlquX7tIOSYPnzl/fGszS6NrB
         DAphPCS/SJ2tcHR4FOOG4fCCFb2Ib3darFFMrGq3qJhiOBgZdpApnvAD7yUJZ/vj1+GH
         WsDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798054219; x=1798659019;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g19QTrHPRXSlP9qy+JkrH/1rHQMAUtK77JY3qITeSs0=;
        b=T0S0ZVb6wFdd0ccFfr5j09qh65nCaG82jAtvJ5GakjTwwoxZuoUh490TVmYBR3yzQE
         R43ItVfbip/EZdIUq2NwRNp0DsW2B9MrNwgZMp1Or6RF7k+uhryTn9DIIBYnSKgDmgtv
         T0D41jvia83m9JVZ/67HB98ErT2gHmsomnN9Nf2KR1BcsNDF3lHcR+2A6jGZ3E2dxVjr
         IAehDXOPeOmdGVB61vJ7y6gJQxexICM/RJVltpIY7Cnd20LWh1Sw5tuRuv3/8qu4A8Qb
         c0HvCndKdk1q0jIilO2DHdGO12ONJL9Pddu1z1IEKE6JCSBxWKbIBhSgQzam5my/3arr
         O0Kg==
X-Forwarded-Encrypted: i=1; AL+hErHKL8O0IEWAgQD7xUFu67qQM78YXWp8JKyRR6yk7Ku6sqy93FeE+eDhxK3BgsCiLaB8S405Iw60wzIohW4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoS6mJNPsinaOlTe7RvE8m3zQimgP13cm2iuD+XXo3i4P5WJ35
	2HO8/+cfc/jCBXDB7tM6reHSLaUoGaHaIOK+s3qwpWQeievmqclSnGIS
X-Gm-Gg: AZFdTZfIAYOpQpjSztdX8JlTc534kqUe1TNW5fZrqXBISsyCU+TVzQ0iZQEhVQYgt0L
	JKVx4TwTOkgtmVmi+7CtMVfgFhS3QPJTV4qqvkBxVtCpnAZ966cI0zANcBHggPa778zXK1JjIxF
	43UKftuIIRREr0c/lMerg/wmyDjPXLvK9O3SmZvmBWDePKoo1DRk6DTgV01wVw6HDAbQV6TWAb5
	ffpjSG1cE0vwz67f5YVZNcanoYAsyWAFJMtV05G1tMJkjtMQTPdB+yK2VtMiRl/Ip+xTFCuZHpK
	ie4qtL0px8JpbQnf3AuWCtdyrIGE9ip18qVjDVzloY8S/EmzxMzjRaaepwMeAI0zlN2jEEF2Xbi
	CZaq0Idc4hzBUqOR2U69pIX3oFGLhzot32VHUNlRSYjrOxJye7SKQ11OApVucYuWUbIBTjLRPuQ
	se9IbwxTUV4weNfbVYPHe4ySle8TXkLvPeprxjc66eMsOGqTiBdcwtIDehaqs8khOxaHw8uCXGo
	H5K8ZdXiOkBQerdQjr+tKKl3JM74N6+bvR9StDMnxYqsmB0msNlrdfAFVhu8OVKhq3P8vpn5x0F
	tNPSSG3DlnucmnFDTFcnSr1J/a1kbwQl8bdtPpyoeKz7Tl6e3X5ycfJVUkoC5/rfLzNd6d+8XgR
	9p5yjux5Q2qKc+GmH2dc13xgI2ayp/A7cQXQxOd6VLStn3hRh6PD9VRlv2iQVhVSVyDERXGcJOQ
	u/yMo=
X-Received: by 2002:a05:6808:1246:b0:573:30a5:f24d with SMTP id 5614622812f47-5899d4b85a2mr5045392b6e.17.1798054219273;
        Wed, 23 Dec 2026 11:30:19 -0800 (PST)
Received: from seth-starch.home.local ([199.244.54.128])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-589c14881c7sm4405655b6e.7.2026.12.23.11.30.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 11:30:17 -0800 (PST)
From: Seth Langer <langerseth15@gmail.com>
To: nathan@kernel.org,
	nsc@kernel.org,
	masahiroy@kernel.org
Cc: linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	langerseth15@gmail.com
Subject: [PATCH v2] kbuild: quote variable expansions in scripts/build-version
Date: Wed, 23 Dec 2026 13:29:47 -0600
Message-ID: <20261223192947.11304-1-langerseth15@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261222023407.41401-1-langerseth15@gmail.com>
References: <20261222023407.41401-1-langerseth15@gmail.com>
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

ShellCheck warns about unquoted variable expansions (SC2086),
which can cause unintended word splitting and pathname expansion
in the general case.

While this is not a problem in practice for this script because
.version is controlled by the script and only contains a number,
quote the variable expansions to silence these warnings.

The warnings were identified using shellcheck-batch (scbatch).
Codex assisted with regression testing, and ChatGPT assisted
with the commit message.

Signed-off-by: Seth Langer <langerseth15@gmail.com>
---
Changes in v2:
- Revise commit message per Nathan's feedback. No code changes.
 
scripts/build-version | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/scripts/build-version b/scripts/build-version
index 537d45815083..69bb7104fa80 100755
--- a/scripts/build-version
+++ b/scripts/build-version
@@ -2,9 +2,9 @@
 # SPDX-License-Identifier: GPL-2.0-only
 
 prev_ver=$(cat .version 2>/dev/null) &&
-ver=$(expr ${prev_ver} + 1 2>/dev/null) ||
+ver=$(expr "${prev_ver}" + 1 2>/dev/null) ||
 ver=1
 
-echo ${ver} > .version
+echo "${ver}" > .version
 
-echo ${ver}
+echo "${ver}"
-- 
2.98.0

