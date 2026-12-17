Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527500;
	b=dJsCLeTOj2ZyEO5vfESJVJAE0kCjpNfbfAjn5X32NWi3Z1kCstQVu+RtU5KvySNlvO31
	 eZTWyX5IU5u+pq/vjsN8RyJBpE2RhlJzfMzOkkHy5bPrtx6O88lPVnnBtJMu3N1YCSjWc
	 sPKa66MPXYivfXyW1AAtXFwTNdFmlPxoP7ETUML1CSYR8dHRP2kiCcZmycVEn6sHapuBK
	 LHuTS2sC/FEla9MpDSd+XRr0zX3vf8mNITmbG+gWM9+6HRdB6ThLCTUXuicpmrZ/GKPD5
	 rPTil7HwofXqaxMzVimmc46EXLVG48zUNvU9IX+wCeDd2h+yYDdHEs36OlAXmPtragw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=2ad8GwqtusRFFTE6Nt+C54xrxdZ/PTTwkUUGqZxUGF0=;
	b=OGUVzYq06xRBeY0VV2s7j1onZB13hTa1RdT9ynadr6MyVm02NxB6VfE1Q0NOiSqrl2IJ
	 QVFZS2zD5CHEQywyFLao+GajYSZcjObhRyXuWkm5//EAa95Njagkiz0W20lWJiMYzQ116
	 GXtIc/nbVE/MXfyDs6ePwwlZ+S502HxxJgEJH/hDvE4v+HSXRXqo6F1j7L9sNkZtXVmzN
	 Ve5SwFhah5j/JHtRnEroawlRlXnYzQetFxDKdvZEBKqPf8EKY3TMDwYWTB8zK5MYiHxZK
	 f4o2a2NOIeIR+wiIX1iqb/ioMaqIqdKP2RIFvMuKacz9D+56oq8Hb8JIaRhtMjxx4YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0gJU1IAE;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B2E360A380C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:11:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B2E360A380C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0gJU1IAE
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso719483f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:11:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527499; x=1798132299; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2ad8GwqtusRFFTE6Nt+C54xrxdZ/PTTwkUUGqZxUGF0=;
        b=0gJU1IAE2SK7e00c8fZiZT6fnFPEcZCPN9wQjFWLGHnC2NJ7oJtCa4IDXZo7l/XXO7
         NeSpjYROk4B49fZx8Ga/BNwX/sbSfTWa5fmnp8rvpqE7ImP/L8pir+La58GXDkCOYwx4
         JzVZT0IwOD2PY29BAOoCfy2e0O0/bJqF6etLMEBoLsBPs/8VO2BUtJWlaDUiKdnAYooC
         SikmPK+URRGd8HQY1rM9l7DiLaVg34I0Ksoc1Sr5eNULZ/KSuCbLguTSNTDSJDmhXbej
         TNPyuu/LOVCf08XIKNWMQtzW+WN2G7rsZN+QQV+P6JcTUBmvQ9AI+2oIf1IfbV5IRK77
         0QUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527499; x=1798132299;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2ad8GwqtusRFFTE6Nt+C54xrxdZ/PTTwkUUGqZxUGF0=;
        b=ch5oGeKjlEQ63bPB+alhsetMQqGWnZF1uEE0+m++9MDGD/8Zndn5FwEAL4sddfeToH
         fBXDYfJro0+TfNN2b+RwXo7GH8m/lnOsLxbpG2Pd4l/UWagbtUdj+8b8ViGZ9Zpp06ar
         QoVOkgMh4a4cLlYZDBTzSFhkEpyw8ZumBw0bG0C35h80IiIzFmn6A/+tTnlJ5zn64jzC
         xbTohq1OdhKtCNOhMNzXkTKMCdjvZmd6+T79qFqbV+TXp2OfjtwYZBEQoe+JiHA19DhL
         qeTnx8VOHB9JK/sfqrpwSsWPtRE5xukZKEtqZtfoxJqd9HPxDsH5qmGn0y5EN4VTGNk1
         Fegw==
X-Forwarded-Encrypted: i=1; AL+hErFk3GczM5s+X1/uEIMjfFih89DZwa9ph0xI1Cc9kmBkggp72QDeuTqG6gVWwZNav9wWtTIlJugPX2ExslQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkhX934RpxbdLMWzIHxyBQJrk1RL0eZVTPGblxSW88iZjMDjKF
	b/U1nN4dAXWbnnZImVGteP7LuGG9fQ06ToS/Gt89zYnvIetvVjPKo8v5
X-Gm-Gg: AZFdTZdf8r0amTiRdfL57i0k+wOi+UXWfnqP5c70+VP0Zllh2S07i66jm4gKK/l0nb1
	4KKFPxEy9GjECp+YghLrm2Pe/iTAUtp72KsGIOdf41ejAGnc+UIgpSb4Finea9lq0j+/gDpV4lD
	yX7Az6fj+53i1F6QANBQla+dSDkdhWk61/o6SE72HdYYGMNGvmZT9gHp6U7N6EJthkvIztJOv9x
	+V5qnY1x/a2kd07E7LW9JE84cluCEXy8eyFzkcWHPo6VB6WDM6UqdOveBcvwaavljPMyr5VLeU0
	gJFH+xm5yW/KBiQ23y9WdN4v8LQYb5dL3oxSfg0rP+xspSWBB7Cmki0cdCkWrMWwLQE0n0Fzohm
	tzU/zEQrHEWMGI+3e0JH+HpTgry+AUlr+41568WFxZFjwNqzXriYdJ7f2Ft5T67rBFyh0ZJX+v5
	6XA5sYtqsYKF2w38x7p1a4/Xmi0K5RZxPC8oTi0m4YLlVNBnG63C9XCRBWdB2fcvAL4q1TVD/rZ
	vwaETEHS2o2cqqTWfOga1PXRTngM+YF6R6cCd64QCp4nR6N7RTjgHn3qWI1hktB8m8xStIMFJA4
	Kz8pidiyi/ZTbQ7HnhYE109JmymJi6iLbqubU7XXqg8FvQWshAvK12bMS8xPS7zphrw6nPvfZec
	=
X-Received: by 2002:a05:6000:4202:b0:4ec:5562:2020 with SMTP id ffacd0b85a97d-4ec55622213mr3512324f8f.55.1797527498875;
        Thu, 17 Dec 2026 09:11:38 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb84ef5ae2sm8540327f8f.34.2026.12.17.09.11.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:38 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:10:59 +0100
Subject: [PATCH v3 09/27] selftests/landlock: Assert
 tracefs_extract_field() results that are used
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-selftests-refactor-v3-9-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

Several trace tests check tracefs_extract_field() with EXPECT_EQ() and
then compare the extracted field.  If the extraction fails, the field
buffer is left uninitialized and the following comparison reads it.

Use ASSERT_EQ() for these calls, as the other trace tests already do.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/trace_test.c | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/tools/testing/selftests/landlock/trace_test.c b/tools/testing/selftests/landlock/trace_test.c
index cb49ce8dbeda..1795d41b779f 100644
--- a/tools/testing/selftests/landlock/trace_test.c
+++ b/tools/testing/selftests/landlock/trace_test.c
@@ -175,25 +175,25 @@ TEST_F(trace, create_ruleset)
 	}
 
 	/* Verify handled_fs matches what we requested. */
-	EXPECT_EQ(0,
+	ASSERT_EQ(0,
 		  tracefs_extract_field(buf, REGEX_CREATE_RULESET(TRACE_TASK),
 					"handled_fs", field, sizeof(field)));
 	EXPECT_STREQ("read_file", field);
 
 	/* Verify handled_net matches. */
-	EXPECT_EQ(0,
+	ASSERT_EQ(0,
 		  tracefs_extract_field(buf, REGEX_CREATE_RULESET(TRACE_TASK),
 					"handled_net", field, sizeof(field)));
 	EXPECT_STREQ("bind_tcp", field);
 
 	/* Verify that no permission is handled. */
-	EXPECT_EQ(0, tracefs_extract_field(
+	ASSERT_EQ(0, tracefs_extract_field(
 			     buf, REGEX_CREATE_RULESET(TRACE_TASK),
 			     "handled_permissions", field, sizeof(field)));
 	EXPECT_STREQ("", field);
 
 	/* Verify version is 0 at creation (no rules added yet). */
-	EXPECT_EQ(0,
+	ASSERT_EQ(0,
 		  tracefs_extract_field(buf, REGEX_CREATE_RULESET(TRACE_TASK),
 					"ruleset", field, sizeof(field)));
 	/* Format is <hex>.<dec>; version is after the dot. */
@@ -363,7 +363,7 @@ TEST_F(trace, create_domain)
 	}
 
 	/* Extract the domain ID from create_domain. */
-	EXPECT_EQ(0, tracefs_extract_field(buf, REGEX_CREATE_DOMAIN(TRACE_TASK),
+	ASSERT_EQ(0, tracefs_extract_field(buf, REGEX_CREATE_DOMAIN(TRACE_TASK),
 					   "domain", domain_id,
 					   sizeof(domain_id)));
 
@@ -371,7 +371,7 @@ TEST_F(trace, create_domain)
 	EXPECT_NE(0, strcmp(domain_id, "0"));
 
 	/* Verify parent=0 (first restriction, no prior domain). */
-	EXPECT_EQ(0, tracefs_extract_field(buf, REGEX_CREATE_DOMAIN(TRACE_TASK),
+	ASSERT_EQ(0, tracefs_extract_field(buf, REGEX_CREATE_DOMAIN(TRACE_TASK),
 					   "parent", parent_id,
 					   sizeof(parent_id)));
 	EXPECT_STREQ("0", parent_id);
@@ -387,7 +387,7 @@ TEST_F(trace, create_domain)
 		TH_LOG("Expected check_rule_inode events\n%s", buf);
 	}
 
-	EXPECT_EQ(0, tracefs_extract_field(buf, REGEX_CHECK_RULE_FS(TRACE_TASK),
+	ASSERT_EQ(0, tracefs_extract_field(buf, REGEX_CHECK_RULE_FS(TRACE_TASK),
 					   "domain", check_domain,
 					   sizeof(check_domain)));
 	EXPECT_STREQ(domain_id, check_domain);
@@ -621,7 +621,7 @@ TEST_F(trace, free_domain)
 	}
 
 	/* Verify denials count matches the single denial we triggered. */
-	EXPECT_EQ(0, tracefs_extract_field(buf, REGEX_FREE_DOMAIN(KWORKER_TASK),
+	ASSERT_EQ(0, tracefs_extract_field(buf, REGEX_FREE_DOMAIN(KWORKER_TASK),
 					   "denials", denials_field,
 					   sizeof(denials_field)));
 	EXPECT_STREQ("1", denials_field);
@@ -906,7 +906,7 @@ TEST_F(trace, non_audit_visible_denial_counting)
 	{
 		TH_LOG("free_domain event not found after 10 retries");
 	}
-	EXPECT_EQ(0, tracefs_extract_field(buf, REGEX_FREE_DOMAIN(KWORKER_TASK),
+	ASSERT_EQ(0, tracefs_extract_field(buf, REGEX_FREE_DOMAIN(KWORKER_TASK),
 					   "denials", denials_field,
 					   sizeof(denials_field)));
 	EXPECT_STREQ("1", denials_field);
@@ -955,7 +955,7 @@ TEST_F(trace, add_rule_net_port_fields)
 	 * (landlock_net_port_attr.port).  On little-endian, htons(8080) is
 	 * 36895, so this comparison catches byte-order bugs.
 	 */
-	EXPECT_EQ(0, tracefs_extract_field(buf,
+	ASSERT_EQ(0, tracefs_extract_field(buf,
 					   REGEX_ADD_RULE_NET_PORT(TRACE_TASK),
 					   "port", field, sizeof(field)));
 	EXPECT_STREQ("8080", field);
@@ -965,7 +965,7 @@ TEST_F(trace, add_rule_net_port_fields)
 	 * net access bits are unhandled because the ruleset only handles
 	 * BIND_TCP).
 	 */
-	EXPECT_EQ(0, tracefs_extract_field(
+	ASSERT_EQ(0, tracefs_extract_field(
 			     buf, REGEX_ADD_RULE_NET_PORT(TRACE_TASK),
 			     "access_rights", field, sizeof(field)));
 	EXPECT_STREQ("bind_tcp|connect_tcp|bind_udp|connect_send_udp", field);

-- 
2.56.1

