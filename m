Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797832869;
	b=VtnzVEQrwcj3Q3KTld0CpdOXx/R0SntidjtOWHUc6um5f3mSBdUfoH2Q1rR8nrJVgwU6
	 rGtHR2FMAaYLWhjJsSqdrqpIZKUydXxoYs9HM+TUAFaE8fJa1N9eDwcjMGMdAgrTJBSQT
	 ooaLNw0ZU9x3bEBS8NGXNoUxbgU4rE2k9J0715rwmTkHXQ/KdokJDGfWoJuu9X0eol9Hd
	 3I9zlCnuGF7Ex4NbRCY2WX4tCvYUWuwddAQts6Ffki7ywGvvffo9KThiwlaQA1cyvQOv8
	 M+Ef/EaaCfwaOchgcv2T0WZXJQGDlrabFX19XBdAObQf0qgeyn15GM/NENDkZNGAVLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797832869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F5CJMXxbHPp2HnDFZyjnEu5QD1g/pfk8b1snG4j8Jbw=;
	b=srUADaZQEtOxveH161VGs0EVZP/sBzlPNzhnWQzlruLoHdzI8wiIbG1xV0QuWO3P9ssR
	 7jqC8wD4JT69DNE5bFkRUfNVVZHTjJ9uTfgFDBcPfhjwQL5jkXslESpRIwW1HIU42qN1M
	 CXimKXwnG40GRhosMK+5j4zS5tG1fCl8bOkY+HVNkoRvBjsmWv+XVEOvY41BOF2JCjLhk
	 W4/USDDhi14NXWgW0csGoGNfRrvlwd2iUp1mTJO/Uk3+Shf/ra0ZricUMeNE0S+67h4DF
	 hVL/lxXj4q2d5ddDFS5i4XYEqSriALPy5vPPRd7tLp/kJrj9yGpJLuaM7h0RqP9fwMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DctDctXu;
	arc=none smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA8E3606A337
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA8E3606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DctDctXu
Received: by mail-oo2-f10.google.com with SMTP id 46e09a7af769-8643e3f135bso198446a34.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:01:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797832868; x=1798437668; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F5CJMXxbHPp2HnDFZyjnEu5QD1g/pfk8b1snG4j8Jbw=;
        b=DctDctXuOjr4RkvRXZu8MnSn11CL2h6oD/s2tC09XHhJR9PwOdEwIgBORWCfjw6c4B
         bpsoPAmHglrEfAUlRWf/Bu4fHSTp1A1v1m0E6v+fdXrHD0Uv9Cob8KmttEYVSimQRXvc
         dUPP3qUfLqZhqe90/lBJGjU+LhqAHPpd58AQ+bv0EqB29xEqMw1RNQcbTfnSVaAsd6Sa
         n+IcCoHAaKfkGN5FgjNEnqVRaUCsN5LH3uA/YmETHVsQedY+MlpAsCl11H7Op1uU2UD3
         cW8F7sKkeckh77XyMcQXzAB1fk76Aq8p0f1Vx2gyMzOC+D8ophPEfdsTsxFF3Zvj0KFS
         XPIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797832868; x=1798437668;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F5CJMXxbHPp2HnDFZyjnEu5QD1g/pfk8b1snG4j8Jbw=;
        b=fMncceCv2Hm24neQ4To/h3J+cno22dwweupuLki/rRibO+oGgkxRpbqrpJHbifgcK2
         2Edsz9ODBEQZjgXMEew6KuR9xqepdlQYE+eoZ4LzfFMWDXvrFUu91/3Xh8PXP0zh2qKQ
         rnnai7t6puYxo2FkpDjQe60g4DHIFzT5Q7eRTikAN0yfnvu8lJcKMiCNMU4GvYK7aUSc
         f/we5n4mWQrBI4PUF65AFU+RLqcwFTpu0vBxzd1tw2D4SqCLlqPxrTVraHijNXCWqBoX
         zCOs1VTROCmZWy2hq1V+wC2kGOlZpqK2Yv3PQ5MZi1UQ88VAZTBcWOhaNsttBKNVJFOm
         qX5w==
X-Forwarded-Encrypted: i=1; AL+hErHybwTKWIqSalEC3xB8yN2dZTPFuXCoVuXaRizeY0xMKQhYYMpFhU4ZPQxX71NVSqxdwWUkb/65RYwl0zE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHg4L3yedvp8nc9P7DVNJeyfF/BgMsl2qu845AjpyaAsPAXVWUm
	RdKr748lXQB8MUdJ5cZ6C0rocH+MJQhkzbT1E6mMHlQFvJWizStaYwFt6sfEcBm5+BDPhA==
X-Gm-Gg: AZFdTZfIghmn4GoPSBTvmGYk12+DKYFSNL7oGY+F7e9MLD620I1IJw2QeN6Suokzzyw
	Z4YPPgfB/csHagLdh3VlaWOQVStDMdaQZDf29whqqOMSIQ8eFx7WWPOJ15PfQuI+k3d+TAs35f5
	bZ26E2RcaIVcfDTUYWubSTQPhkNzATl7VolvJCc5+N9GMRvURaVp4/X4KVk5IDkR2u7edPpu1eK
	4FYeik45fH/6y2Lbfdu68KeOOdm1tENpG+S8aS6TAfuVX6gUFtqEoHA/Cg6bz21u0bE3rCxN0Me
	9RgmxnOapPFFXVlD0sUdDvIMkscYHuT57r07b/GH19N16DWCTSzOtiTXMIpuTqD17uUCExo26Dv
	XW6YPBuu9yJxFtyE0HnGovQ8+Oraa6G5Pszkrjwz/S21g/5mY0jY4quwOiUPl9uFY2R4oy9r6wZ
	N6fBJwz1WSLQS0pvZjCofFSJaB8Een1AhhASYwu6MlRJVBI4WwaoxUbzUjqRYmInI6C+Soqnm7+
	IfzUPfYIGR5rNKjv7RGExmpWYR5gaEnJzEtHnc0W4De+W2NODjUClcbRpQ+GjSNYHRTX92Klffe
	5VsHjMlJsDCIaf5bmAM6buY93U4lsyGcCVlOZ+hiqjrGkl35wjpwEwhEqwIB+2c4+v5BYHVlmx+
	YcWN/oOv4Clb/cFRryrAQaGTD/bTjrfxzMkBWBM/L9R2O8p4VmEvUGn7MRNZH3xxG2nnhPpEtpb
	hlSeM=
X-Received: by 2002:a05:6830:4387:b0:864:4635:e288 with SMTP id 46e09a7af769-8664e534f7emr5251513a34.3.1797832867922;
        Sun, 20 Dec 2026 22:01:07 -0800 (PST)
Received: from seth-starch.home.local ([199.244.54.128])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866689ddabdsm2274692a34.24.2026.12.20.22.01.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:01:07 -0800 (PST)
From: Seth Langer <langerseth15@gmail.com>
To: saravanak@kernel.org
Cc: gregkh@linuxfoundation.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] scripts/dev-needs: quote device paths and split compound tests
Date: Mon, 21 Dec 2026 00:00:26 -0600
Message-ID: <20261221060026.34610-3-langerseth15@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221060026.34610-1-langerseth15@gmail.com>
References: <20261221060026.34610-1-langerseth15@gmail.com>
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

Unquoted expansions in array assignments and function arguments
can cause unintended word splitting and pathname expansion,
altering device paths during dependency traversal.

Quote the affected expansions to preserve individual arguments.
Replace compound test expressions using -a with separate tests
joined by && to avoid ambiguous parsing.

Testing against a synthetic sysfs hierarchy produced identical
stdout, stderr and exit statuses across 112 regression cases.
Three additional failure cases involving whitespace and glob
characters were reproduced and corrected.

Testing was performed using a Bash-backed /bin/sh. Android and
alternative shell implementations remain untested.

The script was identified using shellcheck-batch (scbatch) and
analyzed using ShellCheck 0.12.0. Codex assisted with
implementation and automated testing, and ChatGPT assisted with
the commit message.

Fixes: 51fae39bd501 ("scripts/dev-needs: Add script to list device dependencies")

Signed-off-by: Seth Langer <langerseth15@gmail.com>
---
 scripts/dev-needs.sh | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/scripts/dev-needs.sh b/scripts/dev-needs.sh
index 2707186fb4e5..7ded50303749 100755
--- a/scripts/dev-needs.sh
+++ b/scripts/dev-needs.sh
@@ -105,8 +105,8 @@ function add_parent() {
 		PARENT=$(realpath $PARENT/..)
 	done
 
-	CONSUMERS+=($PARENT)
-	OUT_LIST+=(${CON} ${PARENT})
+	CONSUMERS+=("$PARENT")
+	OUT_LIST+=("$CON" "$PARENT")
 	return 0
 }
 
@@ -134,13 +134,13 @@ function add_suppliers() {
 
 		SUPPLIER=$(realpath $SL/supplier)
 
-		if [ ! -e $SUPPLIER/driver -a ${ALLOW_NO_DRIVER} -eq 0 ]
+		if [ ! -e "$SUPPLIER/driver" ] && [ "$ALLOW_NO_DRIVER" -eq 0 ]
 		then
 			continue
 		fi
 
-		CONSUMERS+=($SUPPLIER)
-		OUT_LIST+=(${CON} ${SUPPLIER})
+		CONSUMERS+=("$SUPPLIER")
+		OUT_LIST+=("$CON" "$SUPPLIER")
 		RET=0
 	done
 
@@ -265,7 +265,7 @@ then
 	exit 1
 fi
 
-CONSUMERS=($@)
+CONSUMERS=("$@")
 OUT_LIST=()
 
 # Do a breadth first, non-recursive tracking of suppliers. The parent is also
@@ -273,17 +273,17 @@ OUT_LIST=()
 i=0
 while [ $i -lt ${#CONSUMERS[@]} ]
 do
-	CONSUMER=$(realpath ${CONSUMERS[$i]})
+	CONSUMER=$(realpath "${CONSUMERS[$i]}")
 	i=$(($i+1))
 
-	if already_seen ${CONSUMER}
+	if already_seen "$CONSUMER"
 	then
 		continue
 	fi
 
 	# If this is not a device with a driver, we don't care about its
 	# suppliers.
-	if [ ! -e ${CONSUMER}/driver -a ${ALLOW_NO_DRIVER} -eq 0 ]
+	if [ ! -e "$CONSUMER/driver" ] && [ "$ALLOW_NO_DRIVER" -eq 0 ]
 	then
 		continue
 	fi
@@ -296,19 +296,19 @@ do
 	# infinite loops. That's because the kernel doesn't allow cycles in
 	# device links unless it's a sync_state_only device link. And we ignore
 	# sync_state_only device links inside add_suppliers.
-	if add_suppliers ${CONSUMER}
+	if add_suppliers "$CONSUMER"
 	then
 		ROOT=0
 	fi
 
-	if add_parent ${CONSUMER}
+	if add_parent "$CONSUMER"
 	then
 		ROOT=0
 	fi
 
 	if [ $ROOT -eq 1 ]
 	then
-		OUT_LIST+=(${CONSUMER} "ROOT")
+		OUT_LIST+=("$CONSUMER" "ROOT")
 	fi
 done
 
-- 
2.56.1

