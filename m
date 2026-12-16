Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396402;
	b=w3hmOQBjCi1clSZ3cGcWh5GNfiulWv+GfaUM54wo5CcQgBSbjhUETA3TSeVnJJVy+R0X
	 aQr/Iz6bnNk+fBXUNQoGnkjr2N8objHgR+W7jFjnntK5FoA18i3KNscDhmTJ4FayleiRf
	 ygMTe5cy7jDI7Xt1VD7Zi33Igp1ONC1IYzXq2OP6ImzQbedjquMCC22YxgZQwrle2dg1f
	 ldUNyuHD2AxE2VTNx/+Pz8JaRfvR7EOF/xaWfqVVM/vquE5HjcqBWz4SH4GJcj3UoMuhp
	 w6MCwCBQT4J8BRrFu2QUwpe6Vi9IrmO7mdHC8XMBqxxYO/LkxgTYVU9yhXvFDTHef3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wsbv1T7SXbJJM5uyJa8/FTSkw8eF6pOss+BwlsxktHc=;
	b=ULQ6g0NbuMBLAAKQE6HrF3hmMtJTzhwuBDBswKaz8LFsQ7lcqi2luMgusL6+5LgTFHDV
	 RNknmBh2htUQ+G5xK3qS1XeDS5DlC4kImaf12xMoPVNL6Q1tkozwdMWJoNfbrZMBRA/IX
	 ldjhnhUVM5xbc2rxOcpfFsRBCkMPTCYT2EUhUnbKaS0s/5D3YWPWUdvtaC/YBo+HK9iY0
	 W7mHiFBF8vfUB3n+yVtxXgmAd6Hnw8gGJYEG9eb36nA/29Djytnw3IaNAUXzwf28GPzSb
	 yvZRY02pg9Xm6MwFsGIbvZPyXFZOGiRyn/4oRroIczyHgpUsLGf27XcjWJ1WQLMuWUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uZgkUGBq;
	arc=none smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EEF4606A32D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:46:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EEF4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uZgkUGBq
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-67df3b1ca06so1559315d50.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:46:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797396400; x=1798001200; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wsbv1T7SXbJJM5uyJa8/FTSkw8eF6pOss+BwlsxktHc=;
        b=uZgkUGBqxqxammoqz+gjFWu5eFgNwD63EWNQpqaqnOuaPZqRtK0QW0QDmDcKnhVFCV
         ITS1VXmgj/rRvWeREYriqUmbI4uiydgOjnFNJDpGT0GkbWS/cWnL1SV+ecgR0LnYvq4g
         Q9Y11rkqRkSxNzmgNtDD2ovR8Ay94oHSPhDizuhJs13/dxB/tq/BzPoBxEtmuvywHamX
         QuCsLWJQit50OlPI1qN8dApr9QEVHcFDrJEe0cDvySx+q/Cn8w7r+evR6Q/zsxtiCpv5
         0YsG7Nji3V2FK5vMUGkkNIYq5FJ5+iCrGbAPgDkFdPnoCaHP0CEixV09eISwD1tGl+zO
         syfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797396400; x=1798001200;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wsbv1T7SXbJJM5uyJa8/FTSkw8eF6pOss+BwlsxktHc=;
        b=VnsHcm7oN3VnEkHdt6epWOx+g9TVPFq6yevFK56ZPRG2zE0vmopSwynBPbVR5S6080
         iWQ4BysPwoMwLzZCoh+20zPPwXR/W0xL/yIggIcvvfWtubfEujufdKyvWTVdAfyTe++H
         0tHHwNTlSR/wy3poT3vfOS2f7uNpNuklkIHNeTfEiHMncY3j4xfBzeeqzhdr4ddLDi2C
         vvMy1KOrGCw/O1lx4moletT/OsnvR+UuyZ1n8w8ETlg5kWTeng9iDLLiZmH9lJpzM/W1
         z0MOLPz2cMVaU3LaEB9C9SIP4mpR9Qry7ZP4W8Y0Q2Rf5vCIR8sJYRueUxCACkexGq2d
         VcrQ==
X-Forwarded-Encrypted: i=1; AL+hErHY77eHCMBOTxElenpacHJMg7m66kpdS6KOk2LuYdqKnzCry/BXWE/LsoKWNwWeKG6tCKGRl4i6plFtQtE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvnXRa/UGqV7FwmpxHr9wgknO+Lmj2yFsmibMkWdQKnLwCkYKP
	zSpSwGDGpzZnCM7aMM6guKq+K2B0j4O5t3Id3hH/GzL4Z2muYxXWPPUx
X-Gm-Gg: AZFdTZcLqTl5H4bXemdkup7YV+D0hoeOd1q6aMFrDb1t3PiRgJJYLzvZSdf/+Fx5E1C
	01ZTpzrhdK8xlmUXb3c+WuZElF8R6Ijg7cBCUzPYJQ7Tb/+i/A0NoQwHvI4RfXFVkR0T+tJnXUt
	F0kirSzOioyDsQUA+OXv9gX1BZZmH9hEcLjrrbT33HFC8LqpuVYdM+Apc2KaS64oOpbdCWfr9Pk
	bdXQOBy7SOTNKl2WfsDgTcvpGHzJ+TcrXp/YwYIG7d+mgUZHpbdySwHtY0rKfFgromWKAzolcIn
	c85UMW6yX74uW+p5t9Civ9SfCjBvZWi6ZJVIiailK0qML3zy5sW0AAIRDOKge7JYBUl8jKLLMlZ
	VAYXwn6zvpd3BAwF5vvAT0bWqbHxFOGZSwC9IGfTJgIXPr8qLhkRo0WytcGxrsZVlb/gNJp02uN
	DUVQ1JFEIeAaCcUo+uS9YF4ADLmNbNHZcpdFrEWfByddX2OBMrnFzL5tcTTESSgUxwHwzw9KuFt
	WZNKAsAi1LuFtcXRxXzPzKQDfSn2IeMcsZHf0k2OwsRARLdzi7cfZLrgH0kSJnGe6q4wrQ7N0Q7
	Kbkpml3x5S0AjEjuwDpGernoP2mbJcJBJH6QweGiNwtg4mBaoxhj3k+PSDF2CIL2vmmw2IUAM+U
	JAHsgWxDrBDxEry4Vhi0O89Mwjoua8BxRGSNLb1hyiEFIIiSUChuE/rMS7fqYJ6DlTjBwXrBQTh
	mng9DFyi5Tig==
X-Received: by 2002:a05:690e:4004:b0:67c:1e14:4fbc with SMTP id 956f58d0204a3-680a56811d2mr531361d50.11.1797396400410;
        Tue, 15 Dec 2026 20:46:40 -0800 (PST)
Received: from codey.elf-ladon.ts.net ([2600:1700:22f5:3930::a])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680aa6071e2sm157184d50.14.2026.12.15.20.46.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:46:40 -0800 (PST)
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
Subject: [PATCH v3 2/4] perf python: Add clockid attribute to session
Date: Wed, 16 Dec 2026 04:46:30 +0000
Message-ID: <20261216044632.519985-3-lalitmaganti@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216044632.519985-1-lalitmaganti@gmail.com>
References: <20261216044632.519985-1-lalitmaganti@gmail.com>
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

