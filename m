Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246987;
	b=uD5DRgegXbsyfNwwiTmDX+J75hlZ5ZVImS7DVxc2Aq8Ugrq0lGWhzvFCZ0SW+P7IlIM1
	 TgFwYOPMzTUZpMeGplqLaQE21jkEQthaz2Qqiw/gtBiV0DkfIADDTcQelTMdm6vjNxYy9
	 SXIc+vfGrojw4MG3yKGe2fnE/pNacYh2ZEPGITJVFFE+D4XPmLZXgVCK48kK2M4q1zWcf
	 M+k25LMFBL1O5hNL4wUKkdQ4vqjL5EoGGskDLRHqo9tz95t+oAHdsSgqeCD2U8T30OvHC
	 tOBssEwF3a9nFHbIa0qEwR03WWjyBXklII2LeQvvgf+dWERO3SDTZ2Euq/4y+LnvffA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246987;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ozK5H2nvCcodCqi3ofiPe02U+B8WH3/Fj3h6+84kNfU=;
	b=oVMSyeSlNcMaUttG8oGnueIoIv00lxaxWp5mIhpZd3bFndhYZFEqKj1/LC+7153ySWmb
	 h0YTOh1R8bbP3khCY4+FlkB2/CjBkOFWCrfGZuCH6VLejk2aH6zdBWulTzuhBhnZVB38Y
	 z1T8XVEjMK6nXyz+rsM7Zo0hUBhodadHhf4qBVeHERhFbz0v2JLA1BZr4K+yt90ATpAzF
	 XXc5XVTvX5zGo8UeKe36g1+HNQzzgPwoQ/Y+8T0a9YR87w3jc2KWhDHcwvzmiRcZDXL4a
	 gGe79aFy87qAEpz031Orb9hAv7AzDTOOghl6BLL7EShcRu7bmqFhQtETiJpxc9bEf6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="T6/CQ9Fn";
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F095B606A687
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:16:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F095B606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T6/CQ9Fn
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3866a784546so4245688eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:16:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797246986; x=1797851786; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ozK5H2nvCcodCqi3ofiPe02U+B8WH3/Fj3h6+84kNfU=;
        b=T6/CQ9FnbRthyjKOmy4ovBog0YmqvxWIj+xHJNQWLMMmGYuCYIj741/0IdFdzJQzZL
         b/6+pXEEkDs9PiHzsZt2eNkt1HK2MC6HErFwaLXfu2If4kf1H8ubP7ZLrUL7GWk207NM
         g2o2KIv6RnvhkdJFGz8CgzJFVjEngaaPVCOsI0z8fk51JkBRCoyrnD3o0F9RtTknhBxl
         FxilppueHNjdmJKyqqq/JHGUnftymBPpKUlOcEDjCAmZTMZdbMUFCalWpTM3gfCPWvwz
         pnANo0BgJG03LgK01JAnkNQoc85DPpaxsa+us4ES9YJJtWSPoEpWlqmCT8bn5Jo7k8Bj
         gt2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246986; x=1797851786;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ozK5H2nvCcodCqi3ofiPe02U+B8WH3/Fj3h6+84kNfU=;
        b=Dmje61Y12p9lmp/j6cd2bJWMpZSU1KKzOHwE+6X90Py4fXUEHrJNTAGnHxJyUz05gx
         23wxQCXQTbkzHj7TJycikctlCuiQeq0X0cC9OKTk2xRrtPmJ37ITwCEXTIPYTqER3mVj
         FyQMYEyPBPdoCr6cjnFWwjan4XkWwu3EEHKgmiAm4yHVZVcYzU6d4l347IlEfWuw/0kJ
         A61QNyokfDdg6cCo0gly0coS75m7j5t7m/4V1k0lkoG1KF2P+QZZ0IAc7eJKyfRT6A37
         8XS1nDXKEQh5CGPXBcGCelupJo0XHLLKKOsra/MzYMFCjBQ0CXhTQL5WtjwMO1oOAPbR
         zG7Q==
X-Forwarded-Encrypted: i=1; AL+hErHI87HNtg0tJXwOtF+T+/anhKA7FNzY5FMMisGSMA+n1mzaYUNrRlO/DY4h6eH6hlTD5oCTkUE8atwfkCk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGehP5Qk9iEOjRjbfBwS8rTJw5m19DXkOYBrSdMuwz+IPFiz4Bs
	A6l04wRgjJ7aGTA5zrJkwJQcUuKibqcvW4+6brv9THU/5KQ8NWQqUwUuubenoX7gbsA=
X-Gm-Gg: AZFdTZdv34VIivzcUPWKcubuKQoKT3oZXIjLsgM/G0FsCbDRZADq5qs9CtLM3Bf86os
	RkH0fyZAzCH/4Yd7t5kyuqKX7OBT2x2DVVstV89Zo5P+bGfYx1ZXfuhvCAPOIplZgGVv1E8wGhU
	rjFCmrelljh/x8QKWAeL0Yw/IE2kyIpuw5NfVijEBp7f0I+fRAX6t+2YunTiH+FAQApFmP7bEEI
	Bn0y1+ZCeY4lZUDmi1kLLW5cc/Khdo8ZZBCe03VY1mmYGWH1jYpzITvyw+8wqF3x327LkXLDg1f
	1OoaApH1xBnkeW8I2uZC4ja+RvH+EFEy3rcikp5wP62/4JzplCbau9tqEgatbV5fTFU6TZ84tjg
	NolspZRhKZHiRu2mHUkowkN7aY9tkPLeNiNIIrQOoG/hK3KqbQNxDnQXfToYHb1XsOA+sI4VOv+
	6lMFnDOqUnHIOgBOPIEz046IPw4iaxXP2G5bdB9D7wjWw7+FVciQw5QCxfGlfYzrCl1MjEo3n7/
	16Vl1Y2+m8XNhrMXBvUWPV+B3lt1+hWD69609bB+kDZ8vf7kSIj9pzQIHRL9HJQ3TEnUfrv9+PR
	Bo4PmLrbyLywOTfhZt9MuofRiUWosIRrtfaWl3Rtxcpwy+rG66ZnmY+vjh8dkJjMbAhgt60pRXd
	J7Q==
X-Received: by 2002:a05:7300:8188:b0:389:f269:35dd with SMTP id 5a478bee46e88-389f63ee605mr9187617eec.36.1797246985983;
        Mon, 14 Dec 2026 03:16:25 -0800 (PST)
Received: from Desktop ([182.161.246.158])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7aesm41833048eec.6.2026.12.14.03.16.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:16:25 -0800 (PST)
From: JunYoung Lee <ljyoung04@gmail.com>
To: peterz@infradead.org
Cc: acme@kernel.org,
	adrian.hunter@intel.com,
	alexander.shishkin@linux.intel.com,
	david@kernel.org,
	irogers@google.com,
	james.clark@linaro.org,
	jgg@ziepe.ca,
	jhubbard@nvidia.com,
	jolsa@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	ljyoung04@gmail.com,
	mark.rutland@arm.com,
	mingo@redhat.com,
	namhyung@kernel.org,
	peterx@redhat.com
Subject: Re: [PATCH v3 2/2] perf/core: Don't loop forever on a bad pmd in perf_get_pgtable_size()
Date: Mon, 14 Dec 2026 20:16:20 +0900
Message-ID: <20261214111620.762626-1-ljyoung04@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214102208.GL2668804@noisy.programming.kicks-ass.net>
References: <20261214102208.GL2668804@noisy.programming.kicks-ass.net>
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

On Mon, Dec 14, 2026, Peter Zijlstra wrote:
> Does it make sense to generalize and write it like so?

Yes, checking every level makes sense. v4 will do that.

One change against your diff: the bad checks have to come after the
leaf checks. A leaf entry also counts as bad on several architectures:
x86 (pmd_bad() and pud_bad() reject _PAGE_PSE), arm64 (!pmd_table()),
riscv (_PAGE_LEAF) and 32-bit ARM (pmd_bad() is pmd_leaf() on 2-level,
!PMD_TABLE_BIT on LPAE).

With the checks in front of the leaf checks, as in your diff, every 2M
and 1G mapping reports a page size of 0. I tried both orders on x86-64
(v7.4-rc7, root, exclude_kernel=0):

                          bad first    bad after leaf
  kernel text (2M)        0            2M
  direct map (2M)         0            2M
  direct map (1G)         0            1G
  vmemmap (2M)            0            2M
  vmalloc (4K)            4K           4K
  espfix                  0            0

espfix is 0 either way because its PUD/PMD entries are built with
(_KERNPG_TABLE & ~_PAGE_RW) | _PAGE_NX, so pud_bad()/pmd_bad() are
true for them. Without any bad check, that pmd makes pte_offset_map()
return NULL and the walk spins on "goto again".

So v4 has, at each level:

        if (pmd_leaf(pmd))
                return pmd_leaf_size(pmd);

        if (pmd_bad(pmd))
                return 0;

pte_offset_map() is given the local copy of pmd, so once that copy has
passed the present, leaf and bad checks it cannot fail, and the
"goto again" retry is dead. v4 drops the retry and turns the NULL
check into a plain "return 0".
