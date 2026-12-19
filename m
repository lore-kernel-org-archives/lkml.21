Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797649379;
	b=PwtK1Z33rjr7Qh56xLzA29vMBJ3er+WIHr39jwl9bfzT9l6PtpMYStR2pc5kIk4ltlVW
	 6zsQ+bJBTf5lpGAmbWLUc/4pNWLULL1d2sf9hHtpECwIcIpiK1GG+qR8yuNW9oMsLb+NL
	 /8Aup+FtHlG89Sortm6t3TnA/RPn4ZBErNBlr/rzrF6aaD30GGghp3oXMv013pFc7EhYW
	 YX13wTW0f1VwYq1BtaAHW9gH2NlSZDdsDAxoPyywusZFi4ce9t/h3VoF5LZ4bIhJlYqp+
	 yVbd9aibL8KlHqI2jO/44p9/GPzvSzNkP9vfqAx+4ZLSBmjcPns/YpIjXp0ElLkR8qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797649379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wsbv1T7SXbJJM5uyJa8/FTSkw8eF6pOss+BwlsxktHc=;
	b=u13tqZ/wdIP2pvdsA7KWvcmgvgjqVDFrLJxOaquT3vzp+t60kaPJXeF2OtxbBYH9yUhO
	 2ihvlg40aHldI9osqcqZOPLogiuVbQYVg3Kzqjt611cDsV2O88UXbY3ulH2vKFssAuMzK
	 dF/gZvLWtIrhOlCtd1bsJ9NVTdGTmxi2/ypd12oVeSR/5L8tnkO0gQ+rQvBnkKeLAmt6I
	 vdT799O+8E8At3VoRyqERHyMxN4a02SXJZtwvkBdBr/AVLax0BeQUCe4xOrCUwKZ2HI6Y
	 1Tbxkl8hhShkdZiUvQ4wlR+LwXJzmgs1rGuGHH4OpGSS1mDC2eC4vYhkFkRVch9kZQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZdwrOxVF;
	arc=none smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A1A1606A687
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 03:02:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A1A1606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZdwrOxVF
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-681d53ff8f8so329693d50.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:02:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797649378; x=1798254178; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wsbv1T7SXbJJM5uyJa8/FTSkw8eF6pOss+BwlsxktHc=;
        b=ZdwrOxVFuMqmdrXUe3zI89g8R/c9j/ByQmOJhgM8eNWCJfQ6h78STQ3TuknDizxEZF
         53tcDtgxKI0OZMZ0kYxmO+goEW1IWUPBI/Rz65/oopLgE8yQ3N7gFYOCF4eBQmkvXcSv
         7N5r4BGRTHL+nyFtn+fxhFw9KzFVoQ6NRJrgUGWBQDTWHyKZ99nGlZEB51mR5zj02FgK
         dHqVkZHXGlb40GCAPpVCDsDyH7lZ6C8ijJYAE9oTJul0vSwk4zXey+ygQJJA3GVLckHT
         hfPb4xKShwt7pOvSmuXwVfzkzOeC++Yfk1KJOblxH8zg93lxa+uYhwF5gU6Yz34UE9+F
         4g2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797649378; x=1798254178;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wsbv1T7SXbJJM5uyJa8/FTSkw8eF6pOss+BwlsxktHc=;
        b=Rb08ZwpKlBsfwjggOUlCwqrLKXCfs4ctbpKUaOAz/hfx50Gt9qrL/i8TtH7MjIPDJk
         JaLIi2JuiV2gtErmvAT63ann2z59WcRqwuxZdI1HTVb/JN5PnFLlMEIVZuYXnIZyOUdm
         bSRBamtuN4LKZJiOtqI6kQS1R9FHY0NwMJwngtb+CsOIAodfgrzMufVUcwaR/+AB8ZrC
         e0B7FSrTWQleQgVJN6f98w0sDuytFUAYQajqHmvPo/WByLtBpztQCFwshbDGCp1EwfXO
         U02tC2Os9z3GiNtMcpCldnGDsTwkbpBavscYbrHYWYqjYI3JANZZQD8xlDbYiUchFrc0
         xmVA==
X-Forwarded-Encrypted: i=1; AL+hErGyq13/+PeMBXLiDLDe5UAf3B5sCmg2Gmg9VNqVsAPYvKcx8ItD9cnN/lp1MKlGlrijAcNWTi0gDGaOPSQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uErI1fh2ZIhVDcTXSnhB85T8wECMhY20IMK3nlK0rq3DTsj7cH/
	Qt7ts/9lE9d6QbuwxV81Yucf02po1x+y4/R3AfJIPd60SlcIPIhgv1Lo
X-Gm-Gg: AZFdTZdT9nXpSdh2fLPJ5hY+x14v9d2rEEOk8OSHUGO7496WMrW0QEENwF5U6FeV+Ol
	akx63iELF+UWxUlz/6eODevDaHB+/yFd8OTpx8fZEUPUfXqWKsCHMaSMvKOOk41scFMfpruP3qt
	mzBT6e0upq/GlavjOcoZRUGt4f2vucIUUuUt8p6o8s04H4VZFLk6vn0Im8C43+Yb1BL4Al0lCI5
	yK345wvDMKiQx5IEYf8h8GZbv1nsyxbv6IAmirOPXDXYK8JSwwm71FAVwtimraudae+ZaNnjzDD
	tjxfyBjcPeeECuwy3cGSFFQv592vadg/OOkNoeRvMVUmPoAO2DGYFAWWLQ5BvmaCRKj13ybE7t6
	QOrV4beTAk7f0c67oo0x94o+b627ySkLcqtkWRnMLEslt8ziFoy/wdmHrpQx1FH/hEeT+3xbad6
	pd+9QPArKU5X70CGY7qq6OYnvFxFZlB8dMSd7nz9U2U4mJKZVrFnxrKNNbjVr7fu8zWl+prOuSr
	ZQUMMeW5hV2TvdPCCybe3460/taWChuAIHqBb+r6B5U+K2MqR/TPIMHzLsGXQeXp8FKSS2VcZEB
	UkjF6c2jS5mkX9xjZw7HHmE9qqa1sRrMQewzSAOiNWqDWZs+AwB/wk9gPmNx1PEUqsw2Ipbj1v/
	Q0/hzOh+N10o9BcikIz+e/Pv8DtHOwgSVMIHHkshN/xr55uTOm68OH7jaykUVpT7Df6mfOB1t3F
	a3tc6IldIyRw==
X-Received: by 2002:a05:690e:47cb:10b0:67e:58f:5736 with SMTP id 956f58d0204a3-681da78ac29mr38169d50.77.1797649378088;
        Fri, 18 Dec 2026 19:02:58 -0800 (PST)
Received: from codey.elf-ladon.ts.net ([2600:1700:22f5:3930::a])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ecb6f3sm3559587b3.29.2026.12.18.19.02.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 19:02:57 -0800 (PST)
From: Lalit Maganti <lalitmaganti@gmail.com>
To: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Ian Rogers <irogers@google.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Samuel Wu <wusamuel@google.com>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lalit Maganti <lalitmaganti@gmail.com>
Subject: [PATCH v4 2/4] perf python: Add clockid attribute to session
Date: Sat, 19 Dec 2026 03:02:48 +0000
Message-ID: <20261219030250.741496-3-lalitmaganti@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219030250.741496-1-lalitmaganti@gmail.com>
References: <20261219030250.741496-1-lalitmaganti@gmail.com>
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
index b37f10a6d894..4807a05661ae 100644
--- a/tools/perf/util/python.c
+++ b/tools/perf/util/python.c
@@ -5321,6 +5321,14 @@ static PyObject *pyrf_session__getattro(struct pyrf_session *psession, PyObject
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

