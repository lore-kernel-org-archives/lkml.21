Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797160663;
	b=ljbqaOo+bfUJQvlsMenQakcBwaR3mxO17RpnG7UDvZSzboaHzESkc0mjC9bfw38gWaZo
	 37e6GmUYIIp9k+CYLmj9smGW2cnyJyaIPeWcRTZKOCy6dP/Jrc/Q7RgO7wQ6IeMqrCEXQ
	 I5sf7EJr21dF+Ebkv6lfkUq1ju7DC2VsRNZJu8irLpQAClVoYlUCssVTa/OoP/xzhNR3l
	 APc67vXYAO3qrakJlhrZEvGCvY02WlM/U9u93b8kIRUyZMG1N+/Uk3mv+4hbImrAXafo3
	 KlXy7Z2JcSqVRFKARSP0qkOt/v/C6o0lRk8YMV/wZ+7pxRI6Qaei4WotutqVAJuqAIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797160663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uI9DWwgrSdbNTZZroMZXsdm9FcktUYGL1bdLXO/IpLU=;
	b=ks8NtHMb+21iw7oBZ8QWNeCk69TchhOTo4a7CfcRlyeR8xcCQsPg8uHd8a8AHr7lhhev
	 u34M38cwEBddtreQs913kRlpxYoDjn4jAv5trJKNIbM4XP+6GPEDSjnZOEVGLAD+grM9A
	 QwgCZbjK5qLtEAgVPYLNOdZ17JFsdzg/M5WFXY2mAeOb1dKxcAm/GaYN0Wzf2CNh1beYJ
	 SAM9Nzh5wssHWaO7Xp00R7dGO1OsP7UXXnq5RAYTFD5Lxn7SUCOOweVoW35Jh6pztBFLv
	 p1Hz35VA6opAaEemtqoKfy0++Bg2VJ0ykyaO12DHEA9HgjW1oHvf9kYmVuaov36s/IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hWs6/BkQ";
	arc=none smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CB95606A329
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 11:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CB95606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hWs6/BkQ
Received: by mail-pj2-f6.google.com with SMTP id d9443c01a7336-2f0a42f6d3aso10974155ad.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 03:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797160662; x=1797765462; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uI9DWwgrSdbNTZZroMZXsdm9FcktUYGL1bdLXO/IpLU=;
        b=hWs6/BkQdgqegiXarkfucaOozX9N58OOs52oJTtf4HP39uas5UdzoO0Mo0LjeenviN
         0Vim4yDlG6+AA5CYt9YAR1cRkKFNnfQ8Xiu1ckDYBVvrMvZq5YO9fV8iZ36niLxTti2Y
         XZdGXA8sVCulMyu/FnXuV302adI83b71ov4/AhJcg+3I1FHCS3D7K9ZF5v5UaqNO6COE
         0XaeSwv2v3nAqBi4RMxQquHfAbNuS6e84mkAx613hOglS2M/KysPHXCPTsib88qzQj6i
         3e7Wd9AivURFOh8gZc1/6CWElacQTWyXPtXkzfkMceD1IYiiVK1Z5RqKiz82snt8fVez
         xJzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797160662; x=1797765462;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uI9DWwgrSdbNTZZroMZXsdm9FcktUYGL1bdLXO/IpLU=;
        b=c56Bv0V8Po7su/J/7q0XSl/lKYGe8XdGksu/hR39Y4uK/06B0R3dif54phIe/L2hrc
         NU8XNdafTmxs+atDHoRjkJdOjprR0TGn+nj9vad8uzmDMI3xHQtdDj3zk95xmVneGOsM
         8OBSHS3v7c9+3G3zVEfpYXPhrRm9dqUIxWcFsd9FvhYMwsyvJpEUF1EQCcgsy4dKPHOU
         Yne5dWFy/94gxB3diiygBp8KireoVytLsPLLqZDno6cQ5Myu7LfAbrLDqXeLuRa3n/sw
         h1Ca2aYYqbOBixC+f3wolKYX259YxbZgANAl5ZkN4LHcDn7nh3641CBP2tcDbSy62qwe
         NOnQ==
X-Forwarded-Encrypted: i=1; AL+hErGxXO0/4WloCT/qKCSDSQgD+JV+hjd5SySUryb1A7uobb7uUIFzwyTndrst25z+skzbf37LUMjHliQ5IWg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrjqNgYL2tQIGhgNBNe+OIPm7Dbky9J3EuyppEkgkaBH/x+6UF
	7ky06l2vcYJ3LzIIODu1nl1D8lagYorKB5JZrvSlVQw4F25AKogn49VM
X-Gm-Gg: AZFdTZd/IrTnfy1NWgSPtMUsvvnD8YwkN04wtAwZjUZ8WizuyvXxGbPIqigkfHnPUTs
	x2iSOOeapFUymvJ43XQA4uPM2lSBsSHxviwCBJ+hakC3GBe5hXFb6Yv95Zk7OJJ6oPPY2iYVJhU
	Zd+9E00mf7SR+RwUobTTS0TW1GjTCK+sXHsXg3RdW2BmQ6mvhQWwW9FzKPeEwD/GwKtbKKZL84M
	KQx7Zv7mSa6QptXluByOiLB59FFHNkmVASR3f6ab1PAcG53seavsLtRWuJosWO0GtL8yqoOp2gV
	IfB/oOF/7vuJVVZzEZ93U/e1alOaS3LsHp9t5zSQurp6ASR8tdLG8CTf2ahMAxVOrYneiStQBHr
	umewRGHR3In8NKQU/nTTUPq7ThfNXj37wCq5kKc+2f+eyJyfQamAoosSg7UlNt04MQlOSK0Os4j
	W21I8uXlg6MQaxBZYK306zQA5HjoPcJb88cIw5ClfteKwWsEgssltBbeVY8ZLGx8YVx7JLJb9X5
	lzETeYYGKpYOs7phMTTBFf5mWvRg40hFfCiBA9t4hev1uI757Ug037Wy6O3ainSRhDJk8pyNd2O
	LonPSDqyVHo8W7dC9MGOKfazf86c2DhHhAw5m6mTZRQ=
X-Received: by 2002:a17:903:2c05:b0:2ed:948:b68 with SMTP id d9443c01a7336-2f49f579ac8mr27679155ad.9.1797160662259;
        Sun, 13 Dec 2026 03:17:42 -0800 (PST)
Received: from mac ([117.185.177.57])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9c058sm16429025ad.63.2026.12.13.03.17.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 03:17:40 -0800 (PST)
From: mahuixin <enjoyyourlife615@gmail.com>
To: nathan@kernel.org,
	nsc@kernel.org
Cc: julianbraha@gmail.com,
	linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] scripts/config: match unset options as complete lines
Date: Sun, 13 Dec 2026 19:17:22 +0800
Message-ID: <20261213111722.41732-1-enjoyyourlife615@gmail.com>
X-Mailer: git-send-email 2.50.1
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

scripts/config --state searches for an unset marker anywhere in .config.
With the following entries, querying EXPERT prints n because the marker
inside CMDLINE matches:

    CONFIG_EXPERT=y
    CONFIG_CMDLINE="tag=# CONFIG_EXPERT is not set"

This also masks the m or undef state if the queried option is modular or
absent.

Use a fixed-string whole-line match for the unset marker.

Tested 15 cases on macOS and arm64 Alpine Linux, including a config
rewritten by Kconfig's olddefconfig. Seven cases fail before the fix
and all 15 pass after it.

AI assistance: OpenAI Codex identified the bug, prepared the fix and
changelog, and wrote and ran the regression checks.

Fixes: 8e54701ea85b ("kconfig: add script to manipulate .config files on the command line")
Signed-off-by: mahuixin <enjoyyourlife615@gmail.com>
---
 scripts/config | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/scripts/config b/scripts/config
index 13b87b7f3..281a0a5e8 100755
--- a/scripts/config
+++ b/scripts/config
@@ -216,7 +216,7 @@ while [ "$1" != "" ] ; do
 		;;
 
 	--state|-s)
-		if grep -q "# ${CONFIG_}$ARG is not set" "$FN" ; then
+		if grep -Fqx "# ${CONFIG_}$ARG is not set" "$FN" ; then
 			echo n
 		else
 			V="$(grep "^${CONFIG_}$ARG=" "$FN")"

base-commit: 1fe824029e30e5192eeeee71c4259ad2d8d64b00
-- 
2.50.1 (Apple Git-155)

