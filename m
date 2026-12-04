Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796405551;
	b=GuxIF+faGRtgSnuV4Xb7ScDUoYPmu///d4k4B2W73J4JMXgWskA2vFxxghgjk1/5GbOd
	 1zY5D3ILiVxLOf6B7pLYvS4m8OZW1K46ispxtGxk6qABpMO5MlNhMoBQKgKC4aFLoenNv
	 eOBtpmZfidfPsMWfOBOiCRQFIMJwmhtq/dCQD1ZxPbRvgnuochH5aGiqVNgatNMG+gSVJ
	 Y3I/0L6d9HyhTHCGY1eKaPAQTin9/fkcRk+EqNzArxonNQBXsAd7uwOaUVR7shSxhdX+z
	 6riITCaIBuyinM38FS6Axsm7riDeuhxjiopUAYhD4T1cNn2KH3UzUwy3plIeXczEgew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=A5NRbmdhCpMSHx5N4ArqaTZVzcHQ/dXEcFRUQ94Ns5A=;
	b=bBJvFsCiS6y+gKpw7eIRQLUnvXrcPylEXMsoBau453xJIJ8tr6VoInkX787+kjo33h8o
	 abyZSaQfEOvQs3/zrzzUO/4NQ1l+6J4ro49eD9C3PgvXVLt9TilO9ROdBQFoCAjTc+Kz4
	 2Jmq3nZr+e5d6Oc3Ywfp+AC32HkkdDWu0JE+Ndg23sWsAlstY7QF5VTDOBbDx26DeaQN4
	 9QrPnJLpBsExt9nonVL5sJcbcnyqEypvoxudYP0rpuVhFY5+OZWcTvIfSxXNGSvT0qTu9
	 U0OEi6aYo6/Iq8NaAS4Blcz1FdIP+bf2uvCccojhR70MLTK89VdJ5PAtbRlU2fsq8jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Upaz+9z+;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7FED606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 17:32:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7FED606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Upaz+9z+
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce12ecc2af9so141330a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 09:32:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796405550; x=1797010350; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A5NRbmdhCpMSHx5N4ArqaTZVzcHQ/dXEcFRUQ94Ns5A=;
        b=Upaz+9z+oA77D6DauLzcB+pAO+zgWQwxPVPXSnIADQvKEi+aCzCAGLprWEhZN69RHx
         7MG52Te33oeP22HGqkVI5NCOnBiNDdxVnkYnzdIh9OLPfpuSqT2/nHPNM6g80W6NmPDD
         Q+ebxMeZPjs6ToTFWCRpz9nsarTarKdkaGNRKJBysdNfZBAi1weiJH5GvRTxT+gXoPyT
         Tjslbc1vyGdNL05EXJkjtyLxGCBrXEbXvqvGvu6SN0+XJNLzFsBlYiH3G17SYdAkwI1x
         YKzow4QstephBb+APmFcGUGfGbnwUwDlZu+9dXoWhxGrvZBsLRh0Om9aRHpXaRFduP/9
         HkDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796405550; x=1797010350;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A5NRbmdhCpMSHx5N4ArqaTZVzcHQ/dXEcFRUQ94Ns5A=;
        b=xq5A0xM6S4K76cFkGK68e9Y6Rfy3DSrYjkbplXqxsrMEHUp5MST+DEq/znd9SdLLHT
         wL4tl+LoovwRs749/WfrQy2sKDijZGdcPmxw/1ciJhGppDmHyZBxcMgTfgOhXeF2e0RB
         Je07feQBxaLZFfI2PPR9qnU6rb2UWy1EvGXqpsPvh0737BnyfiLqSYZYcT5t0hMpPgQU
         7BoA7wbpAsKwDUQi2+hKkk1G9lGGXyPH84RPD4balbi4BI5sjQQvF7qe00NTufjxbu4I
         I6T0xNBfiDN65Sh6YLkxNY93WQhkVWyWm4QOt2ankACIwwpvy1REsWUL/RDwgV7ERy7y
         npgg==
X-Forwarded-Encrypted: i=1; AL+hErHLthX/X3iC/Sj4ee2X0G3mxvKlUMl4nBO+67UBtHkgAeie2zN6Bh/w+/AvhIMP+kF4YuHvHqZuxBc6IyU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE88iJ42u/sjDY6ESSWGDH1bNm+vKk1CcjpOwSELFyBYB04pqzd
	/lweGcfuiyYyI8mWPqoBeIFEsVmQ6vDmLn0XxW98rAdThzW04F8fImrh
X-Gm-Gg: AZFdTZfnrACqdHIv2LI+U10PHI0/fNXvExsRPL8FzswAlorXhRRcqN1G6K+pzt32b/M
	o7beTlzt5efQPdxqLecf7cNxp6TX9eB2lit0YsXAhLn8SmYMkzif7PXNDHI+elXN08Ie52rrxZN
	UHblN+/E0w2hXcigmunsqXl/RcougY8W6n9K1zSvvNoWegTX78bFf0gZO3zOBykhpONbQ0zC/PF
	u6iD6/daDO5hMzNEmzDexC6HA0MSAzxxceSEs8U38de+S7eKKmw+oe6cx3ZfxJf/ft0EYgcfdLE
	YiqLptspMRFWkY8mn1kPYZkVnj9tli/Id9z7hWcA46YqZCh4ncUprj7HVxmcmj3SEYuwytM2tKo
	5aaPlpv+KkLQ/VPLPfbmR0yA2IMe9Nd4xFVq18OqL/GtuOvLqUAMV8V9KctbgBlgn8r03Ueym8b
	MdeQuPQDcybTGqT+uL2Lf0pPHV7pTZc7g4fOGSiptZmTHBVgoGfHMKqs0iHg8d3jTo3JHy4KoRK
	lRdEhym3xxpK9d+tTH5LWcsLWCZkkwau9fJ2lEDwmCZygJB9KIUYNYJkU6aHOYic2lldB1OxyNy
	gqSOKshDfTj+BBlszOGIkDlNaIMHL45YNwfQI/kZFxaCcylPuFiXkWylt1k=
X-Received: by 2002:a17:90b:4b87:b0:3a0:d82b:237b with SMTP id 98e67ed59e1d1-3b5e0648cd3mr1626667a91.25.1796405549929;
        Fri, 04 Dec 2026 09:32:29 -0800 (PST)
Received: from [192.168.18.15] ([118.150.29.205])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc732b1sm4993686a91.16.2026.12.04.09.32.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:32:29 -0800 (PST)
From: Kurt Lin <lylin1023@gmail.com>
Date: Sat, 05 Dec 2026 01:31:57 +0800
Subject: [PATCH 1/4] selftests/mm: don't wait for a hugetlb reservation
 that is expected to fail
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261205-hugetlb-charge-multi-cgroup-v1-1-e88105afc12a@gmail.com>
References: <20261205-hugetlb-charge-multi-cgroup-v1-0-e88105afc12a@gmail.com>
In-Reply-To: <20261205-hugetlb-charge-multi-cgroup-v1-0-e88105afc12a@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Shuah Khan <shuah@kernel.org>, Mina Almasry <almasrymina@google.com>, 
 Sayali Patil <sayalip@linux.ibm.com>, Zi Yan <ziy@nvidia.com>, 
 Song Hu <husong@kylinos.cn>, linux-mm@kvack.org, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Li Wang <li.wang@linux.dev>, Kurt Lin <lylin1023@gmail.com>
X-Mailer: b4 0.14.3

After a synchronous write, write_hugetlbfs_and_get_usage() waits for
the reservation usage to reach the requested size, even when the
reservation is expected to fail. That wait then times out after 60
seconds.

The "more than reservation" and "more than cgroup limit" cases, hidden
by a stray 'continue' today, take this path. When they were restored,
the hugetlb category of the linux-mm CI hit its 300 second timeout
after three such waits.

Only wait when the reservation is expected to succeed.

Signed-off-by: Kurt Lin <lylin1023@gmail.com>
---
 tools/testing/selftests/mm/charge_reserved_hugetlb.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh b/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
index 65065b1377b2..043cc1b1eb5f 100755
--- a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
+++ b/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
@@ -252,7 +252,7 @@ function write_hugetlbfs_and_get_usage() {
       "$cgroup" "$path" "$method" "$private" "$reserve"
     local write_result=$?
 
-    if [[ "$reserve" != "-n" ]]; then
+    if [[ "$reserve" != "-n" ]] && [[ "$expect_failure" != 1 ]]; then
       wait_for_hugetlb_memory_to_get_reserved "$cgroup" "$size"
     fi
   fi

-- 
2.56.1

