Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116022;
	b=RKd1+J2CI8H8KzkAFvHNloXL4INQyWLFRB4HFnapg1+qVt6h/Ec552ugmc5BOdzHHFsF
	 q7wjQnTvLxst6bsQl/7pBNIsoAzAD+Nzimqf4sHzqEivllGKARc8sjoB5OO5tqKpOq026
	 7TTFhMT51l/quUhew0fYxbIROG7D6fewdwWCZNltEC6keSCfWEuwLS7qUC2tvgiSXg/2d
	 0wC/duhxYYhIaFNS5Wkndw1qLXWOkS8lzDiktN4ZJWjRe3hFxkfteFZx2ziyBc7OY7p9A
	 ahNeT0otahUd02lNvaeqY1X/DpM0n/YcgO+KgiPepAFYm/LLy5lYr6x8CjowaRMD1Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116022;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cUqAgbtUK4hAuMc2t2hK1F38PRBuILhgXfGs91LTZn0=;
	b=NzXNyRsP38yvg5h2bn6Ixks1vX938L2xIzmTmw8qse9A5LnjnXrjPZ2KWEFsaAhYE8dU
	 4rfVI/h9QCqHZ+tb+jHVgcwmARP/6TsICERSnQSRzQhCulaZPuUZ43oZKcQXsbES0/Le7
	 86C7+nlWwnqX34Q7N+kXtFwMf/WxHMNfT4FV4GkaWhCphQCes2ePUgIjv7Gm+2QIbu5ey
	 l4Ap+Fh4XOk3+Ya9c5Hu9piuG95ngmU/wJlVgA2IRps0Siz5PUA2+9s2GxdH+xGHS+lwM
	 S7K4RCT6s4z45JD4Yhh7Un2K6pJhjXlfiC1oDzZ4EITtXwSKrqlJXzT5101u5qKP6Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kekl3hkh;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37896606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:07:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37896606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kekl3hkh
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38190551625so21640875eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:07:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796116021; x=1796720821; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cUqAgbtUK4hAuMc2t2hK1F38PRBuILhgXfGs91LTZn0=;
        b=kekl3hkhkrc1kIu22aYLYOejWw6iBC2urQR/Q6mXbJ+TBzcXA4zIVqi9JgEiQxCq5Q
         OCvYlmlxwtDFFeCQGv7spn0oeoyx0rmsQlb50Npp95vGTbsRukK3bB6dbH+ld7Baffkl
         UFVfRf9y3Xr8XWoNFkTA19Le0jLMd/e2pFRtnoPnQm4vQaJdr1kdyCZ5Au8zaz6jQ2v1
         93v73Z8BSRaBsI/tw9DaPTTTF5hNEPy7vXOYATAYlFSa3pa827OiDw3VUC6KPCoV2geJ
         3TIGOVErP6MdKHTa3qF22SxPW5PoG6stwDgjUD4BgiA6GXDrjvN21k+Obo+z/bHeyMfk
         D++g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116021; x=1796720821;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cUqAgbtUK4hAuMc2t2hK1F38PRBuILhgXfGs91LTZn0=;
        b=K6yNjwhkLKZVDxlKZ3oR6XtqWNINtJt5u7B+vp08Q1WhTGXXJORxmKsljq/c1cSyo0
         Zz0izAvyiDEPYD160+JdoQtzAhKDYWyQuA9ptN0CaVAQeWFUboIhyFS+zDZEdzcnXUUw
         Mvl+O2OJNuGWN2kfYWAgjnIkH7PdoTViZyvEAFSqaBelF86sVwtgYmCeszEA59U53Z18
         h+5MGp8NRldGwIY5h1sfiFDQAElCY3zqPec1a5x5ioPxG8ZFMudCBuMB2t7qiVvwKKUq
         PlLdl+HfZLtr0TzUWCzI+3yYjFywbPo4zJD5I7+XqXAaSQ3GQSvuz6iNSbBQG+JYCjVN
         1x/w==
X-Forwarded-Encrypted: i=1; AL+hErH7ZSuaT/wE3Kzce5PnP3x/0T/XOVeXl3PhJMhG6OJpa1Z5z4T76IjMpbFRCnXUtHBa3oKHNjbd8Y9j/YI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+dU2m+VmI1K8GWftBYwZjpixss57zFDnGsvZ2Rycylu+8lrnbe
	nEKDLp0ExSGyxRgiETsQZFNGZQ9gHvYcVNJuENjsb+xZcLec8AoqmudA
X-Gm-Gg: AZFdTZcKwc2gKtS3KgZTUEDFQmszjH/sGb07VnagUNSY38/Y0ygXWOSBjEiucwcMCix
	i3S1UVnu5yYUW5+iDHEode/0D6Z5OrhMgLRuCvIUrJRgb+doMU98xKLWIPJEhncOnOVGNliJRQj
	50RFiSuXGL7ZfYI73TYsZ+QtqOBLYcVhAAuh/zOWwXmsHC3+lJEzvdiBR6chXSb0uBz4fEvDo8l
	WPMZoDRdB4XnWqITJ9pHU782SuBNugobtMXjTpx2udV572tML/XB//NiMx7YpSWY11bFPdg04Qh
	cizBN8Mm9mIqc66pxe/Cn4MFANdK5mxYlIcFxZ5vhABuhOpSGK0msY98Pj2QlQOBGGW9ohSAWOj
	ORnPMlbQbXGsQY4/HniHqN0QZU3G790tKMlqWDb6EvCnLovmqfafL3LD2nopKrORyfPnT8rpLlw
	Y828Z4CMi8lU0JXK3lPcxHLE4rXr+LiWfqJnFMIN+Juj+PNTX7GUwNPT4Il/THvsqgYRcKIPlIm
	YLoMqcKwDEM9bChVkdgEgPO213iTxc4bhIU2zAWn1HUrEy8Z1MoCGho9Mx1WG6qEB2jrdm9ZNzV
	OXW8JIzJ6GLJniaYTdu8IPve9+LL2QO76ZRUcQnw7g==
X-Received: by 2002:a05:693c:88cd:20b0:386:a16d:1bce with SMTP id 5a478bee46e88-386a16d1cb0mr28450947eec.36.1796116021304;
        Tue, 01 Dec 2026 01:07:01 -0800 (PST)
Received: from 10-86-27-207.ban-spse ([165.204.217.251])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm68131562eec.17.2026.12.01.01.06.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:07:00 -0800 (PST)
From: Gokul K <gokul02k@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	kvm@vger.kernel.org
Cc: Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Peter Gonda <pgonda@google.com>,
	Jing Zhang <jingzhangos@google.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] KVM: selftests: Free the stats id string when no stats are defined
Date: Tue,  1 Dec 2026 14:36:32 +0530
Message-ID: <20261201090632.2482795-4-gokul02k@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201090632.2482795-1-gokul02k@gmail.com>
References: <20261201090632.2482795-1-gokul02k@gmail.com>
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

stats_test() allocates the id string before it sanity checks the header,
then returns early if the kernel reports no stats descriptors. The normal
path frees id along with stats_desc and stats_data, but this return does
not, so the allocation is lost.

A goto would be wrong here: stats_desc and stats_data are still
uninitialised at this point, and the common exit path frees both. Free the
one live allocation instead.

Fixes: 0b45d58738cd ("KVM: selftests: Add selftest for KVM statistics data binary interface")
Signed-off-by: Gokul K <gokul02k@gmail.com>
---
 tools/testing/selftests/kvm/kvm_binary_stats_test.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/testing/selftests/kvm/kvm_binary_stats_test.c b/tools/testing/selftests/kvm/kvm_binary_stats_test.c
index b7dbde9c0843..89ae011ffae9 100644
--- a/tools/testing/selftests/kvm/kvm_binary_stats_test.c
+++ b/tools/testing/selftests/kvm/kvm_binary_stats_test.c
@@ -53,6 +53,7 @@ static void stats_test(int stats_fd)
 	/* Sanity check for other fields in header */
 	if (header.num_desc == 0) {
 		ksft_print_msg("No KVM stats defined!\n");
+		free(id);
 		return;
 	}
 	/*
-- 
2.54.0


