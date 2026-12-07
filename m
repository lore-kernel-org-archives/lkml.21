Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663040;
	b=kxs4syc9PwRuc0kX0jSp0CzyDTfc62z1/CEmbnhatWMXC+9hzel650nznvr5kJOp/Wwc
	 2vEjRBFGXCcWY2k2XlVQ4GwfPv7EmZV4UZn8JXEGUOjfK1UIORBcLecx40CVgBaK5BNpQ
	 WW06QULgDRuJbfYlDgHfXIYnBla/w5jHv5mKL6If1nm9Q73ikxNmpM1N0rNPfJ/lnMx4E
	 x+oGdtLCpO5KonLX4PrCzrxzf7lg59UsPtMy/nkxNacdegov7/IBMqh2U5Rf10zqo2ZNb
	 0WugakcosZXSz1eq7612imbW7JfFxMXAop0K6mVHpeP4+wF8kRXDVo5ll+l+xFkzwgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iequnsdKK5OIGZ0bEqQLxuN4J2W8VScA/ylFldm1vYo=;
	b=eeWVXQ7XaIVSlh6IVMkJiC/GzwlvDFlQWecUXLQmcvJ8KYPGKxWqmwSXqkM9GeKhw5UU
	 Zqu2A3PlA00UHQwUgoV042uxkC1SYcVu2DRS5xJuElEfD8t6XTDqtYAeIbf7YHkkLTPJA
	 ye0CqLepxIyWlKNcA3KcEte+38ZVSjDHdk5RfkvnGHyoSk8L1XAibCvvQN6THP5or2ZzL
	 Fn5F/xiwrfM4GtEORPCV2uO4F1feKFO4uYm7Zkkg8yiMhLd1y/vSXLkdbveanXytcnUNC
	 4KUIT66ZAxVDcjCpdwqplq6cfwCpAC0cwoUbIOeXVMUCRHq0MfaUgQVQS28s2Ztpc4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rHuFqkRl;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD269606A322
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:03:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD269606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rHuFqkRl
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38747f42472so5722378eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:03:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796663039; x=1797267839; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iequnsdKK5OIGZ0bEqQLxuN4J2W8VScA/ylFldm1vYo=;
        b=rHuFqkRl4piJ6A/J6qe2668QLg+hdXUz+w/FOW1vv1SgjxSvyAEOtv7j48fiPwp22v
         7GlltU3LjKApgi8oPfDkiWi2YH7W2NZIaWVT72Iu7OMSZqrfBcPitrilOZZDF1NWQISi
         ZCiaybLi8WvmObZUnXJSNaD+4g5SyaDgxZxz1pu6OpnxjFdEqRJSyk7gVFzPdwpYWRIY
         ODrqCbNvDWztVE9skJmTy5Jn57W1D9Ao4EU0Fqy1epkbt7n0aeY998gSEkQZ+S5Sn7PX
         aFu3x/Na4M7TtVppMaJkLfoE5qzWfgRogMEQuY3MG+wlUGGfvStdmv3CHV1UdJLq+byh
         8D6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663039; x=1797267839;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iequnsdKK5OIGZ0bEqQLxuN4J2W8VScA/ylFldm1vYo=;
        b=XQC7DgkQqWdQC8H3Cg1VXnTHH2TwXu7kgZ5QC1My6FB7PkLnGblLoM6NFSqAWBbkVu
         ot2xsGT3fJjuVzWxEvInaNVOjqrPD0RlhjaJr3hpMhUdvw41yHUVJNj1QfOojcNhJtJA
         zh2tbLlBsNHJm2lk7JKqGxSholGrPsA2pcF5uhC3qqWg0TtarNFA9ptvCXhnp7FuidSE
         HQWwMRG73O1oWlMEzNVDHnvyxWpVx5wzT89ZWh5y3zT3fSFFxfA+oPeSivjYOFGNCiir
         8ik+20PKP3d1IX5XBQCEoNHila3bMJSgirRMoJgQwBfFb8grLbPpRh0rpnw9iSbU/Jw2
         VadQ==
X-Forwarded-Encrypted: i=1; AL+hErGbgKK2aJy9Tuzzy/FB1Yzm1zge24Imf22ajVHAr3GmXTN7/jlprr1At9XpzHLEpNKCyi5kNpLKzGqreq0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+qxRYPyiERto8JbMCgs2k04+n+HtzmMdBE6rKljvYZbKG7NUAD
	v93tLjsAzhSIYUYOkPvhLw+wHXRi3uzb16yEEqhFW+wrjMus/WepZUOA
X-Gm-Gg: AZFdTZfdr+BXd8A+fvCJzp/CyjdbAoCL4AGwlhk6RgOe18A1k25AL+F2RQVVKtY90fv
	e0BbhSyxttW0Ry6relLbzPat1A7HG1CSOkpueIxh22L27/BwgTndJBZ9Ld4Ef789nkdKiJUnTbO
	q0wO1HbiZhEvfGL9B6Jp/TAOOIgjlzMMknhKqwTtod7BTaWtgI3p3fgF/xrjPjxJsv0OOAmcl7E
	oaSGgvLeds4WLLmiYp/I/6hpFM1I49tcnb9964K5G4OSRjoUfpUkLX13zyLJW+qe10stRbQYqVQ
	09pNL2lXEaKrJJmOnhfCLHIk9iUH0rWb14JVYvZP8l18CF8HTCfqxMs1wvgb3mA95hRW3Q7uSNU
	XYmKtqTeWNbwQpReM9XRuGZtbe2CHc+xLy7i13816JhfBgnwbYZf/lPbKclaAK1ZqWep7qkxLkb
	zdhosK0zYj0SJDHt6jh34wplO7nMAI+qBBvkuchsWdIs9kR/ZVCoqxefH9SLsfxzq0Mc7yqFpMB
	MPm9CcDtpE+lwFY9ho4d7Tksv012L1FcWlMMGps951ddHMWy+4/iQYhQHVzo92X8Si/uufuMCSy
	J7jw4cUEkNefElY1tk4LU7PcIxIFXCo0Z2V4MFGlQnHrxUp9TT9P/Q==
X-Received: by 2002:a05:693c:69cd:b0:384:7b4c:8564 with SMTP id 5a478bee46e88-3875222a38emr9225334eec.41.1796663038467;
        Mon, 07 Dec 2026 09:03:58 -0800 (PST)
Received: from ubuntu ([110.9.142.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm66347611eec.7.2026.12.07.09.03.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:03:58 -0800 (PST)
From: Sang-Heon Jeon <ekffu200098@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Harry Yoo <harry@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>
Cc: Christoph Lameter <cl@gentwo.org>,
	Danilo Krummrich <dakr@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Hao Li <hao.li@linux.dev>,
	"Jose A . Perez de Azpillaga" <azpijr@gmail.com>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Michal Hocko <mhocko@suse.com>,
	Roman Gushchin <roman.gushchin@linux.dev>
Subject: [PATCH v2 1/4] mm/slub: remove always-true check in calculate_sizes()
Date: Tue,  8 Dec 2026 02:03:02 +0900
Message-ID: <20261207170310.2766044-2-ekffu200098@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207170310.2766044-1-ekffu200098@gmail.com>
References: <20261207170310.2766044-1-ekffu200098@gmail.com>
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

When calculate_order() succeeds, a slab of the returned order holds at
least one and at most MAX_OBJS_PER_PAGE objects, so oo_objects(s->oo)
is never zero.

So remove the check and return 1 explicitly.

No functional change.

Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
---
 mm/slub.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/slub.c b/mm/slub.c
index 47a664427c50..e966a0de1515 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -8233,7 +8233,7 @@ static int calculate_sizes(struct kmem_cache_args *args, struct kmem_cache *s)
 	s->oo = oo_make(order, size);
 	s->min = oo_make(get_order(size), size);
 
-	return !!oo_objects(s->oo);
+	return 1;
 }
 
 static void list_slab_objects(struct kmem_cache *s, struct slab *slab)
-- 
2.53.0

