Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798390896;
	b=kOnOv5EkSf8hU+xjTEwqgzDm/3lruBbFO6bD2pDNVkjzB8uTI/ujMwaH+/mk9aeZxaNq
	 hQijFGezwX23o3f6U7u0Lxe16DgTY6+Mv+sByEk2nAY8BqaM8sHrIv6CmE43SxxDhiA0d
	 3ob8KaQHgk+REj4hfaZPZilyTDlCeO7fVlwL/FsJ6ZIHUbibw+emcL0LYZe5V8BxBLb9f
	 /7K6Mg0D8bQ9XsBSbZfmB6BcZRgKKiLOoZ1C/P10YeWR9UB9cHr5FrN1+9ssM1gqb1hW2
	 ONli4x67o0K+Gj27ZA3PUuno4il2p9FBTa3f/o7hNu0FjF1Eg8Ilg5IPoIErDdvAKRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798390896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L3fSbiOu7gl8ZZ+OLiM7WAs4VBph5e7zpi/89qK2Oc0=;
	b=5U9fLCFbVVm/1Teg5EwDfwRf6w2SS0Tl/fgacXNIT+YIniixzbiVU9kYouKSJqzXEUYo
	 +ToVs8dotU5ovNr09KcvoVuyC4Hj7HLy0379wmKL5cyTLqMtnhtZVuVrlYoEfSgPl7t95
	 temhNSeUN6XNgnwH4XaBj0ua9oJXK15O73BD4BIpFoCJySmyQKtOJ/WCWmzbczmqb7Hpd
	 vXYuHBqSzhU/Gw1CvzjhA82Zmu+yLW45GqSI7rvboi7HCMv2Tr2XGVvLGlUcnRUM8ijSh
	 avUac6W5i/2KGORb6V+Dk263/lJzqUBxrmuaAQahLBJS+7h72Z2dGtec/rKyE/goq2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ftrlkrdp;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 050D8606A325
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 17:01:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 050D8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ftrlkrdp
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8f2a3f8942aso540215b3a.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 09:01:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798390895; x=1798995695; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L3fSbiOu7gl8ZZ+OLiM7WAs4VBph5e7zpi/89qK2Oc0=;
        b=ftrlkrdp0wSqNDBnuGaOoUh0Mvv+pzqZ9FD+qo4PsSBTTm4ABgQi04mvCx+B9ZV8NU
         oCN3ck5ArBCBcZsAleT0I9YSe9L3VApOMo1i5MQ/IJOCe3iM/x2j341SI8wcjFuC9n3D
         E6T5N244t2hmaPvNvpPDcIj0yiwtCYuzazZ8BpRcFYTDHQKqevD/h3HSTY+bPw1FIGN1
         l3fmXcBqQmLmLnRaoLjSLi4YGd19D9QrUvZueUFZVy1rywLJPI40fyr6NW6ZX/a4I6Ph
         fhzk2rMiL8LkWGX9HA+LCSTC/esr5IWtJKYsMOEKUSmkqm6s5wEkGDgoT//zJZsY8ykS
         /Oyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798390895; x=1798995695;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L3fSbiOu7gl8ZZ+OLiM7WAs4VBph5e7zpi/89qK2Oc0=;
        b=fFOisjnb0LMvdh4O3agPcTiQ82A3aPX1UQCYa8NZXpdxGcdq+MkjTpKl8l3khNDJEh
         t8wfitBiNLDnpg97A2wRHQALgaPaw5bC9aeY0mMZtdOFxCySkhUlVyfwId0bdzNQ2jHT
         k6/nYxsv4ySMC+BLs0Ia1Fm8yDjI1oZdqKmKNcgvptJLvdZIM0vyBb6FW/rs1hhesXgB
         bUL3vJinIekBnW9NeYqMx5I8SJpz2hXcCoPsd67C+GNqUAGaSVYglXgdf+7UDJnMBT+u
         sTFaVxL3OjQvPcZAu642icI8oyc68v2FoDRL3SV+FjILRHVJoPB3HuY0QDZ2f7M1oYQJ
         /VKA==
X-Forwarded-Encrypted: i=1; AL+hErESBVXdbWUJ3Ewy+FrGuMnGEgTixRzqWGTW68lDe7xbBAR8hBrJHao8pOIoLX8oeCvMlXO8L3hsWjJKQaA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcoJg57KlMCtoWiCWxm9qAjkI4S/kgpszKdPu0iXhgcyDuGTqp
	haWulwHQqSVWX9KY+8sF0q+/JEWeqZmP2Pho/EZrA+WI03xFbxPLSh3xCe3KDWna
X-Gm-Gg: AZFdTZfmA1mt3i9KZJoh0YgWjAZQF45dpVc4qbVRIHkXvqixXfRcKn50HdAl7WuootZ
	U5zUXhINMXLOjuz3aw2uhfNkjQ7djdJWO47BLQ8cBo8xcVV1hq90zg3pKB37119TWUKqpz2kmgm
	5wJ+8TqPWao6M6oDtQFd2zuCdx8TsMKll4/bd0NBUNl3bDUBFsu7NmVNyy/3KnKADEIh+YiF6hh
	FER8amjstzTRpcko6M3Jp0+MO1oXrAF6jPI7823uiyTPNMLGYGR+bmnfOVGDD1vQ7ymhzDF11SZ
	Lzll7/F2n0W4irDeyzWwCQfBBwAoCbTS13o79HpC9JZmPRj+vsq40Wk6Kdq3I8+DlkxB/aNwFs0
	9vKSiyHlV50KsxpKovKLXIH/5VQPXLHNMfRLzlPkUxKITxup732xRvOlsYZCrgEoz5F9HaXZRrg
	RZg4fSoAoMCsjpPsLiQsc6EtKIyEU0LjamvVVN2IzpKSFL+YWggH/OjFKFJANoqQoiihjzrol1L
	fHVropf4C7HZ+fUaMsaKdFZN5Muyw7B8Ipdri9dKsw/2PvATrBD9MrcYcfB2Nvv+ZYcu8qtZeQz
	Tjgq7oWUMXgUI9E/OJhmeFlvkOuVUzwb7PgN4vbQdPQkC+P2BCV7FzsYvf4apkNKE6CyXw/PwvL
	hmh0PHvv3cqwho1pW36oMTfWlfloHfhQF4m0sc5NLqbBquEglpdRH4JOvPuKvwNuNjL9jfJqBKv
	z2OdQYKoDOozk=
X-Received: by 2002:a17:90b:4c4d:b0:3b9:c3a9:6d6 with SMTP id 98e67ed59e1d1-3bbbb7e0186mr13907157a91.65.1798390895107;
        Sun, 27 Dec 2026 09:01:35 -0800 (PST)
Received: from kernel.. ([116.128.244.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm15479669a91.15.2026.12.27.09.01.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:01:34 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: paulmck@kernel.org,
	josh@joshtriplett.org
Cc: Kunwu Chan <kunwu.chan@gmail.com>,
	rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	jiangshanlai@gmail.com,
	shuah@kernel.org,
	frederic@kernel.org,
	rcu@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 03/14] rcutorture: Propagate kvm-again batch failures
Date: Mon, 28 Dec 2026 01:00:56 +0800
Message-ID: <c554077e9345cbdc42e44c0f8f1e3133e7cb0d84.1798390398.git.kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798390398.git.kunwu.chan@gmail.com>
References: <cover.1798390398.git.kunwu.chan@gmail.com>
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

If a batch fails before starting a guest, kvm-again.sh can recheck
the old build-only results and return success.

Stop at the first failed batch and pass its status through tee.
Only run recheck once all batches have finished successfully.

Fixes: 7cf86c0b6279 ("torture: Add kvm-again.sh to rerun a previous torture-test")
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 tools/testing/selftests/rcutorture/bin/kvm-again.sh | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/rcutorture/bin/kvm-again.sh b/tools/testing/selftests/rcutorture/bin/kvm-again.sh
index 9060b3dc8926..5ee19e98bff9 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-again.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-again.sh
@@ -247,6 +247,8 @@ if test -n "$dryrun"
 then
 	echo ---- Dryrun complete, directory: $rundir | tee -a "$rundir/log"
 else
-	( cd "$rundir"; sh $T/runbatches.sh ) | tee -a "$rundir/log"
+	# Preserve a failed batch's status across later batches and tee.
+	set -o pipefail
+	( cd "$rundir" && sh -e "$T/runbatches.sh" ) | tee -a "$rundir/log" || exit $?
 	kvm-end-run-stats.sh "$rundir" "$starttime"
 fi
-- 
2.43.0

