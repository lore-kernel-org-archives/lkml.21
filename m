Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660171;
	b=YL9wuckyZvamVdMuVNcOOP90eiDjahMgQgyEmxD3CHZjg5vZIxXNyBdtVPEgXDkap+Lk
	 WQnUCfoNc3i6sTBmDGerDwCKtnwfMlAsGx+sL43rtG8nIZ/U19N8OQDk0E1o5M9yg4dzW
	 /FHOe1DTOSw3tmYo/THdrn+wfu+mzbNH0q85SxlBKSPetMmj75CSpycoGuRWKP1xqsC0U
	 uG3s/2xohQx0pwhhT69oSsVJqpma1zYCKX+Wc5xKhwTj7ixH5V/Zk5NTpk9dLF08IRuoM
	 1ye8xc2pqnrO6bUPlc+BR85lwa8bNL+ZcV0mOu7HDI1TU/+aYg+zN7VFWHU30n+Hxqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t10gTufazDneMU3Znfab2vEGosinkdp/bc4UVZ9CghM=;
	b=mdDGUPvr9kSYAcPhziFpWAy8UL14q3UFeA5y+HNkHBBbfAvrlwwPrN9eWk/6eN5m77az
	 AtqquvVNUl+/4V+trZ+hgSje49p09vFJBA0uJ3NKtLMMdCE5DO0T5uqdUTs8Oo8tOj30d
	 je+1RECycz9jCHOkURXyulqFR4Y8IuTVO+dbcqu2S4Y76H8UpW2qu5bl6wISd5ueFsc7k
	 vPd32R6XvA2/EYiDzzptlvfqGiw0oY3CxnM7Wvso10vNbhoR7FC+t+VUhH4uOEML3RNtb
	 DLVMqeOmaivvCmIlKrVvlaxyHLuBKgqYgDYDEr2fJ+mcZoE04tVwb03+gQjhHzznSPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vP+hoVix;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D06A606A683
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:16:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D06A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vP+hoVix
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b4e18369c8so21505707b3.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:16:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796660170; x=1797264970; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t10gTufazDneMU3Znfab2vEGosinkdp/bc4UVZ9CghM=;
        b=vP+hoVix8YdH706QhDleDcn19uF5vbLat2YXfeQKuT2egljBF74DaJfrC46aB7MJpf
         ip53Hn6XQd+7jL14bmf8F8OoY5NuMvIinB6obQaSJEXpuogN4RIREjxcZ9LqqFLdYHpW
         VHBtTe9dIVPmp8HIFpMUCKJpaJbxM3upAQi2QW0PIP9PZVaC4N+9+JVUyrJ+F3mGA8Cs
         fBLSa41/UIEdo+XwSiosBFFu0kD9EnJQIW4RIvDS+hX8ZFk8hR+tdLrBzhfk6raYPe4D
         7ev459AEszwduoBsHEnatdcCoD/7f4zTpuf2kSEVgrFWpwn6zzXIbcky897jva0M+wnX
         uV+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660170; x=1797264970;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t10gTufazDneMU3Znfab2vEGosinkdp/bc4UVZ9CghM=;
        b=Fj5vheXEIulV1UZbo1CFqURZMXdrCSyyBPPcgrn1ff1cnkim0R+pNGK1NrOTVcwwVy
         G/870RmICPxaT3kZUNL0Occ13fU41jEb0ni/E9vnd21qfcv/ga0Lv1ee8V+jpFzX3w6S
         NE5zwKhF+1Uc147D+Uo1cn4MC+B+w0+LIutejBV5I+8mLLKYseGoRmL81/isUcoSVood
         6rIEQEsaKvRGpYX76AM8St5Yzw1NULefqG7hV9M1yKbTHfwvC9D0qC2sePtP3cWJetNZ
         zu0gkIq4nrNf5TqhFPelT4gpABx0yn5YuZiwsQvskEkeiQHDbDoFxfMHSgiP/jW06LtE
         cMBQ==
X-Forwarded-Encrypted: i=1; AL+hErE1Qm/P93/I6ULaIFAUDUyESEGz/9wuxvuDX/8mW/xjxSkzyb0swEAO3OReTYE2gqcSu22RyYEwHXOE/rY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHf50RjEPlUi8XmlVa0SxvM4nhoIxZEG4JZlC3x642xSwUzW0V/
	yVgI2M1NJwgAZ/ZV5U/BJoF5NYFBxq14EzjX6To6E0fSQd88YEuy7YW+Z238uUECHe8M4w==
X-Gm-Gg: AZFdTZdmKodh+38ybSixcx7HuWb6a/21cpIWuqjmJCawJUswjoegx+TEdglLqEZt/Zj
	eJJ09mrPma73GtjvTz8WipUrd48Si7f2e/hcxqKoGfO/rd8jzt0bXkI0nFNmGH9oWF+sVWTsa6j
	R8oFatnfit+TaCzVjj/X9Jefjd3KabeLge4RmhPxI/3srqm+LX/GG6ah8FoIIPgdYURjkr1nKu5
	FyW1GEBzIBpqu2sp210faU3Lb94WyO4xrRYiFj9WsyEwxOUO+5XdWxxIyQYV4E2O9RFi6u6cHgb
	G8UKwp9Lvc9mcXc+4O6rsxcFFKApx5BQwC4hmJPJSsLTP9u0b4IXxJIEBwMTTNmj3/xiZ8hdWVm
	A3wq3MeXnf9ji+ssUJBRprodxCFOICT4tACNo8N5tpFAMfAFZxFT1KBrSwJ7Fr2cfaR4szoWpK0
	Uo70VITEkFZr7aaGkGkPN1dW3URB3voVQj+F2E8aMyGV4oahk872uDKzdQ4fiYqFjHzICdqRzZn
	NCLPmx+Nq/hpeAbFgKz/qwbmmxlR8Ydu2i9lEMzRH8RApeOROZaIoxbuXuEBTOQrZhv7ZuPHBcP
	CCUQ3eFAP9LzSkFtJMEOtLYLroqaFrlmkynsa7oip4EuaVPdJeejd7Iq92dMcArfcDqpVMBdwM5
	9OWr4AlzAu+5qRcieVS+wWaGqZCEh1zhkMvrn/hJ8cEA=
X-Received: by 2002:a05:690c:6610:b0:8b4:cb03:c8ed with SMTP id 00721157ae682-8b660d7972bmr40484597b3.46.1796660170043;
        Mon, 07 Dec 2026 08:16:10 -0800 (PST)
Received: from codey.elf-ladon.ts.net ([2600:1700:22f5:3930::a])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660dc3662sm48509567b3.34.2026.12.07.08.16.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:16:09 -0800 (PST)
From: Lalit Maganti <lalitmaganti@gmail.com>
To: acme@kernel.org,
	namhyung@kernel.org,
	irogers@google.com
Cc: adrian.hunter@intel.com,
	james.clark@linaro.org,
	jolsa@kernel.org,
	mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	peterz@infradead.org,
	mingo@redhat.com,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lalit Maganti <lalitmaganti@gmail.com>
Subject: [PATCH v2 2/4] perf python: Add clockid attribute to session
Date: Mon,  7 Dec 2026 16:15:59 +0000
Message-ID: <20261207161601.1483420-3-lalitmaganti@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207161601.1483420-1-lalitmaganti@gmail.com>
References: <20261207161601.1483420-1-lalitmaganti@gmail.com>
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

With perf record -k/--clockid, sample times come from the given clock
instead of the perf clock, and the clock is saved in the perf.data
header. perf.session doesn't expose it, so a script can't tell which
clock its timestamps are in.

Add a "clockid" attribute with the clockid_t from the header, or None
if the default perf clock was used.

Signed-off-by: Lalit Maganti <lalitmaganti@gmail.com>
---
 tools/perf/python/perf.pyi | 1 +
 tools/perf/util/python.c   | 8 ++++++++
 2 files changed, 9 insertions(+)

diff --git a/tools/perf/python/perf.pyi b/tools/perf/python/perf.pyi
index a206501c85d2..0fefeeb9a46e 100644
--- a/tools/perf/python/perf.pyi
+++ b/tools/perf/python/perf.pyi
@@ -501,6 +501,7 @@ class session:
         ...
     e_machine: int
     is_64_bit: bool
+    clockid: Optional[int]
     def process_events(self) -> None:
         """Process all events in the session."""
         ...
diff --git a/tools/perf/util/python.c b/tools/perf/util/python.c
index 2a9eb3fccb40..4e79b1e6ae4f 100644
--- a/tools/perf/util/python.c
+++ b/tools/perf/util/python.c
@@ -5326,6 +5326,14 @@ static PyObject *pyrf_session__getattro(struct pyrf_session *psession, PyObject
 			return PyBool_FromLong(sizeof(void *) == 8);
 		}
 	}
+	if (!strcmp(name_str, "clockid")) {
+		/* The clockid_t of perf record -k, None for the perf clock. */
+		struct perf_env *env = perf_session__env(psession->session);
+
+		if (!env->clock.enabled)
+			Py_RETURN_NONE;
+		return PyLong_FromLong(env->clock.clockid);
+	}
 	return PyObject_GenericGetAttr((PyObject *) psession, attr_name);
 }
 
-- 
2.56.1

