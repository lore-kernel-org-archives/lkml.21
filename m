Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998314;
	b=HoD/bYe5nA1OyBk0zm2f860Ufiqo3QEqmhGKuCR23hCOJPs7A8O9zudrQAvrnA7M14et
	 cnaY2FxZUJAXF/mwAMbgtMk+tdZ6w6PXrfjFIij/P4KnywhzPdXOoDURcHZJO0RT3i1lt
	 84J09VhD3lXLQCF8TH6NxyDNfUlsEAzYtcHGHEV3gpiXwYI0/h4NtK4pfYK1dJIG3DYls
	 eW9/sKGYB5J5MnrjsrW/BsVbfrPQXL2q1/cUBGAhz1rtVTDbCZV4zVBm8hpxC/iGf1wYx
	 giLqBlD3i5eAtrZWPuR3keQLeUTKUXlTKSDsTJ2zP5o/MyZ7+XT7z5ghhQ7G923NvWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X79JIj7LVOIu0cN0OajkH7SoCoh/Hir8ARNITntmmHc=;
	b=xrI11TNjQlln8dZR1lUpAv8yB2WFOWlceKNDhbn+TwZoRUKEvOVO15vSifz+UZV63CtC
	 Gboaldeo0GnZd9AbIdMnV9t7fvPMvirJaFZSHTGL+eJAusdb0NVqfOdMLnSkKUgWNZ9I8
	 nCgm27/tMRv+Bhw4zT+5zdm+lMZfLCNl1TJsZ1rQ7myC9Q9yczsw5GviKUT5LiGhJZMGl
	 ItB4yVKCbtf+iEle9U4vRwpIngMAaa0/OUJ9j46AuNPzP+qZqiYd/BGD3spA5RhtaTMp4
	 mK4rWMY/zdRiYQ8/Oii9RvYOu/JduODfWexQKZC6lztoe3FKGcMECpmrWyrKpRE9+Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lUtfmBCx;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5F0660A261A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5F0660A261A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lUtfmBCx
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-491846221ffso560809f8f.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:11:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998312; x=1797603112; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X79JIj7LVOIu0cN0OajkH7SoCoh/Hir8ARNITntmmHc=;
        b=lUtfmBCxrO70ZQUdswoKnqGulRJWROocgwb4dZBnRKMUdcvC0aUvLNTLFx0NuX+897
         okwcTsOLj+LUm0hWFklVYlaWFusfCk7/5V9iKRaDvUEwd9ajnVMJeGMATaB9v3qqD3tq
         bHglBQt8Sqo8CizT4NWdYc+dTd08tmRybj/cwmQoggvPLAwnXl88uomGR5YmeJ2KE416
         1E31e3y/9QDRmuMruyu++ZhJsscp5nSWJChjw7Lep+9cz56tjZcIA95Qv+qQhKRPauXt
         cga6J/lTdF80HooMKRqLtWdYPQBwvJq/y2Q0AgLne22uqoogdNLjy5ljQtbtgJfoijLE
         Qk2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998312; x=1797603112;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X79JIj7LVOIu0cN0OajkH7SoCoh/Hir8ARNITntmmHc=;
        b=Wz0YYbAHWoFP7P9+pp1ENjvNWCwZzkGSGz+TbTjivW3CQ7iXNotnSiwd/6GjnvKZh/
         SbOKGo9poR6SAlWl/V0XR/MHU/54rKjc+fxP9hFhzElLvFhwYTyRi9GJEN4u2BkmhoJY
         6HIKpruc3Timy4lAOiUq86pps33kuw5IAsTlx3R5IbMWdF2R67GJOD0WJTfpAD3SDZ7w
         kAWpFZ741VDQCeeZaPnQmtNn220O0tFGLqyewMvUm7JKh55zym/pqksQmE/4gz1ga7pj
         XJUw8XqZZWEH5edhfldMWw5ON2rI/g+CqDKTEbg3EBKDPxVIli2NVZAnZUjt8352Ozd8
         VPnw==
X-Forwarded-Encrypted: i=1; AL+hErEKUl7Pw2EILv6dEMk/S9YFEycCKQtadxpnPJKPkj10opExiXcXwn3k4zdDTWt7WlzYB4DnipAhw91XqwI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+coptxV8MkgCOdQdhFhdDanrIkBKFG8ZLdHOXOG0u45oJ/qBY
	BK+j7HG5LTKOKThis1UhnkNpo/pkwcUII6Llzvmj/3ICsWWtTaFKpfOq1C5LhrUFpHY=
X-Gm-Gg: AZFdTZdHcqLFVRBWg2P9sM1o+ICpF+N9Jllfu4STr/K7pAneLQmRqubdDIYqKZCOQcF
	JQHmhyHq8sgA655ZYJ4n3CsW9SiXk/IojVAmA9RLqHHKGFLsX5niaxfHVfAlafr5+f8X+SG9S9c
	WhFTm9a7pMDAIoBEBoSJOEWec7ZpeSKqgH3tqjbecr8Ote59yR8UIcnNAOvIJyeQLiU2WKeWifM
	feW2EHNEr+ImAs7V2U5THkMd48xfWPiiumRt8TBkaR88k4IM6H6SuNPlmAZZxHzgxSWPQn9avKb
	yQKBZTJioEadC4ZWcntKm8vdl7J9nTq43P4E2xB+apKYtW63iBK3IRA8eHCO3mA2kLDOtvV6i5u
	+o2nUqGDct+VBjTcT11RYzGFRLYms3/CRVHEsKgj2j9zfx//gmkiN5F5Mbqr+um+LNk3B3ANnRN
	edkwRVaHuQojVKP1jfPbuIp1MUX8fsA193VcEAiaJE8v6QWWUmhfMZob7nwlZwZDpcc0dvFLLzz
	1jXUKdxBZL32UC8NNz2/0/T0BGxEzm7xQTpmmyb9c4OoK4sm3IygemXaSrCWM2TY+io5pPGR0AZ
	hqB0iK2LsE2Rsvrc4NUFh1fDovHPjMOTl5I4tNZZVk4IACQ=
X-Received: by 2002:a5d:4bc7:0:b0:4a6:4ac6:d952 with SMTP id ffacd0b85a97d-4e33d64061bmr3752870f8f.31.1796998311998;
        Fri, 11 Dec 2026 06:11:51 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:51 -0800 (PST)
From: Vincent Guittot <vincent.guittot@linaro.org>
To: mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	linux-kernel@vger.kernel.org,
	lukasz.luba@arm.com,
	rafael@kernel.org,
	linux-pm@vger.kernel.org,
	tj@kernel.org,
	void@manifault.com,
	arighi@nvidia.com,
	changwoo@igalia.com,
	sched-ext@lists.linux.dev
Cc: qyousef@layalina.io,
	christian.loehle@arm.com,
	pierre.gondois@arm.com,
	sshegde@linux.ibm.com,
	kayracizmeci@gmail.com,
	tim.c.chen@linux.intel.com,
	elif.topuz@arm.com,
	qiliang.yuan@linux.dev,
	Vincent Guittot <vincent.guittot@linaro.org>
Subject: [PATCH 17/20 v4] energy model: Add a get previous state function
Date: Fri, 11 Dec 2026 15:11:15 +0100
Message-ID: <20261211141119.1442608-18-vincent.guittot@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211141119.1442608-1-vincent.guittot@linaro.org>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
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

Instead of parsing the entire EM table everytime, add a function to get the
previous state.

Will be used in the scheduler feec() function.

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
Acked-by: Rafael J. Wysocki (Intel) <rafael@kernel.org>
---
 include/linux/energy_model.h | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/include/linux/energy_model.h b/include/linux/energy_model.h
index c909a8ba22e8..89cf109cbca6 100644
--- a/include/linux/energy_model.h
+++ b/include/linux/energy_model.h
@@ -224,6 +224,26 @@ em_pd_get_efficient_state(struct em_perf_state *table,
 	return max_ps;
 }
 
+static inline int
+em_pd_get_previous_state(struct em_perf_state *table,
+			 struct em_perf_domain *pd, int idx)
+{
+	unsigned long pd_flags = pd->flags;
+	int min_ps = pd->min_perf_state;
+	struct em_perf_state *ps;
+	int i;
+
+	for (i = idx - 1; i >= min_ps; i--) {
+		ps = &table[i];
+		if (pd_flags & EM_PERF_DOMAIN_SKIP_INEFFICIENCIES &&
+		    ps->flags & EM_PERF_STATE_INEFFICIENT)
+			continue;
+		return i;
+	}
+
+	return -1;
+}
+
 /**
  * em_cpu_energy() - Estimates the energy consumed by the CPUs of a
  *		performance domain
@@ -375,6 +395,18 @@ static inline struct em_perf_domain *em_pd_get(struct device *dev)
 {
 	return NULL;
 }
+static inline int
+em_pd_get_efficient_state(struct em_perf_state *table,
+			  struct em_perf_domain *pd, unsigned long max_util)
+{
+	return 0;
+}
+static inline int
+em_pd_get_previous_state(struct em_perf_state *table,
+			 struct em_perf_domain *pd, int idx)
+{
+	return -1;
+}
 static inline unsigned long em_cpu_energy(struct em_perf_domain *pd,
 			unsigned long max_util, unsigned long sum_util,
 			unsigned long allowed_cpu_cap)
-- 
2.53.0

