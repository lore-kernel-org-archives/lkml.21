Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797923474;
	b=euYbHYIwAoSCpsJDZvpAXzWWWvmPd56P11uuvK7BHrl3MF+owZBAeG/BuqvJO5/RoQhS
	 STrMXbEQQBqG3XBGdve+hbSKRZe+lnsLgDlbGjodpFGAw+gVbrKw7g9t2+ApJMg1M+Z9d
	 U4x+GUkJP927wSKeiLjLmwtYSvfOQztzfL1x/KufxpiBZh87LV9sUxtE4voKVnU51WXw+
	 Jtlv+bSNv8N5ZS+HzeFv4A0azMtx5Db2c2ymWIHGybc+Adu+gh7CflqnizsTmePShN7tF
	 ihq10wtckFbRtgPZcwNGS8qlQvxFR2z4hi9Is0AK2rboLis7IvXtKqTViiAP+BmKcuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R/Qf6mL8vxZ9oN1hZtaJf28flPschXQxvK4pylfgVcw=;
	b=0ic9eaBgtWPYc9eADqoLgJ/4/GMMBEGnOesIqxWAwcnrCoK18hDQq86w/vJJZeQ2MPWX
	 MMMhZA2nzkJhTtC42VDqk9K6JinVkC94ldAp+bo7DcS0nplEDe1VetGzeFs1BKQrMDJMb
	 nrsNnrbJmZFYmcr7fdiq1So6mPuC6DsBP+iiDWXELQp8SaDiKU0ZD+jvqdPzmbO2m8rLq
	 pjA6UPWoczdDyw1Xqsvq+SfwneQkIB3xNyKEoOi2LWudMcYg0nGiaszDvNtoPd8yPc4xt
	 Gsc3TDRhU8J6iMo7+prFkZ24TOvaLrRQVnD8FLLQhW5emSW8naj33EU8o7okLQjK3dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jHw30oYY;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AC30606A681
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 07:11:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AC30606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jHw30oYY
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-15ea896ddc8so655256c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 23:11:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797923473; x=1798528273; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R/Qf6mL8vxZ9oN1hZtaJf28flPschXQxvK4pylfgVcw=;
        b=jHw30oYYxKGhtVx7Jt5ByXCx50+MXuSkS6Qjx4+IbAfiElupMcqKOzeXOgZsYQ8mFN
         3l+Oe0G7AJkyt891ywUR97VvxQmrxom7YX4U6v6p30OZR6kSWt9iMFalhKc0VT/PpTIb
         x17+u2+vfTBUaBLBGyuOT0XHvsFbkpR3lfkWrSR1M/ItxfYasi1LKOecn10AOGI8S4Oe
         qGj3MbJ3DY9IAhlMU3EGONjyR59kXx2cb9RdOmMgxx0oVHQ2mAvgxW7uaJyEVrzYKJwH
         q5NsePw8eBLAlWdigRx9u+8icpF+1Cix1ugyOG/iuOgkLpayFirEDlgtkazvkeKqZ8SO
         q4HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797923473; x=1798528273;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R/Qf6mL8vxZ9oN1hZtaJf28flPschXQxvK4pylfgVcw=;
        b=obLQnnMlLa/rLWd/raP2Rh3s+96Wv1zdb01pU/MxU1aVnQPdXsZpKR5KG19MM1TWxK
         Mi6aCDGzuxNGPKZqNLGJVgtfsfNlQxP2I15CRAgAtnviKNx8Nm+nfF2I6XzoCIvNrze4
         w6pdYzLcKh5gOM2J9rlHttUkq2xrVSsirRvL9pZX73jnaAE5hR5KxqF3kaTz69kg92YH
         qywUd9EM3LijQslYeWaniQAQIGtBqaqN4XGOnU/R5a1Oi3q001qkno+6vyn0P4diO9P/
         FZ4my2t1++FcuJ4/sIpOj6mcMiEFsj1inXu1fTwL4L8XH5gBxsTbaPRyw/oOI79yu8+q
         EGMw==
X-Forwarded-Encrypted: i=1; AL+hErE9AeXXOwMtgF8LlfgJPZepSUtc5KqAcqHJHodJn1uaBWzB9FAi8cE2dqVLMwmB/iYniwowqnP6Tnov9NQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOIMqFmxHjITQy7h+hfK1rXSPtghlBD5aSfsk0ogdh4jYvwDfD
	e5z9o1oy3Js6cKM1IyXrO3wtAx9O+OD6kQBzF8H9QFbpjotlWijCax9lgA3MAYveHc0=
X-Gm-Gg: AZFdTZcutwSvnhahKOfaljs46JrOxfCkJHH4O/dUlgINSAw9rx3QfwqYrEmH4MfFKRB
	kYtm4iHIaT3eDqgafXjDGgRS3QW4ndMuAuR6RDiD4AIkGFORQ05LYM/Z5znLk6bq7CzxG+TO4NG
	HsJkVYDLMZXFWLzCUnLNvZGY1BJoIhEpWJwtKse1asRKJs4Nx983nnr50f7IRo75Gbo54190G+o
	7gpm/4sejz5pBfjHjduG1pnTu9qA+8TVgcWoG4n0GqEYeBwcRbL1kYuphnadoRiN+xjPQ9WM2id
	DnviY4K1ymEDebsPDXqNdQCUEb19S2FUmIwhzP4B79QWJpd4zB3PbpE5BJbO8JiX6V7eutqQSlX
	5cukLJSfvYxxApZ8fOqCetTkLTJySZ5+AyS4Lrikt8644Vwt6ZUK1B33cgZnVSyiM5MOYb0fZpL
	Ehz789rlVN6ZVPKxoh0RI1ItuFJgUj/ZNFK7USnV9qFx/LfmyFfw3s4hmeCu6c78SIwEY1E1MxL
	TdzEVTqodt2EgrXldZbvNMzVe15pVPjIn8IQJUJ9Z2BTmHjNVRcZFF67bCQVKER2QENp129Senm
	J5XoGIPw2W3fLKZJEB3JO59t+7CnPkl4vFDhDVIzbELqmeJPMb/l8aA0j40/J8Vw9XR/YCuWiCY
	0rxpLWlLHAcUexKjAluDi7xGvbdDvz9y5A7MvUZqHH610g0hzyc0hMrlCH4vvqpnV+jXN3yi6
X-Received: by 2002:a05:7300:504:b0:379:f7aa:1013 with SMTP id 5a478bee46e88-38b182a901cmr1628175eec.15.1797923472985;
        Mon, 21 Dec 2026 23:11:12 -0800 (PST)
Received: from Developer ([102.70.111.57])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm36000863c88.11.2026.12.21.23.11.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 23:11:12 -0800 (PST)
From: Seke Kazuru <kazuruuni@gmail.com>
To: Mike Rapoport <rppt@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	Chen Pei <cp0613@linux.alibaba.com>,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] kho: restore the linux,kho-scratch device tree property name
Date: Tue, 22 Dec 2026 09:10:54 +0200
Message-ID: <20261222071055.597-1-kazuruuni@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
In-Reply-To: <ayesLWYsZz_OB3H1@kernel.org>
References: <20261216102159.1434-1-kazuruuni@gmail.com> <CAL_Jsq+3MBrU14r+Zr1XvvqHc_0nSR-+sAPWCQ0q-7xree9L2w@mail.gmail.com> <CAJATrkyeXgE3Ghqv381xzv-Sj846pB9eet=b7YF_m0eyB0Pf9A@mail.gmail.com> <ayesLWYsZz_OB3H1@kernel.org>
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

Hi Mike,

On Sun, Dec 20, 2026 at 12:21:33PM +0200, Mike Rapoport wrote:
> Please don't top-post on the Linux kernel mailing lists.

Sorry about that.

> https://lore.kernel.org/kexec/20260811162642.3504565-1-pratyush@kernel.org/

Thanks.

> The renaming series should have bumped compatibility string, that's the
> only fix required.

Agreed that the string should change. One thing on arm64: the
compatible check is in kho_populate(), and early_init_dt_check_kho()
returns before calling it when linux,kho-bootmem is missing. So with
"kho-v5", an update from v7.3 on arm64 would still drop the handover
with no message. On x86 the receiver would print "incompatible with
'kho-v5'".

Would a two-patch v2 be acceptable: bump KHO_FDT_COMPATIBLE to "kho-v5",
and add a pr_warn() in early_init_dt_check_kho() when linux,kho-fdt is
present without linux,kho-bootmem?

Thanks,
Seke
