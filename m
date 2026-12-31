Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728092;
	b=plGgyOVCpRaS0m+o507UD+mlK14B0t1m9xUYsT+wtYsSzegACTXl2O9FzIWWITVKubUu
	 OExYFt9KOqrtwmZ6LPR4aZMZYxTmUhbr/5Z47x0Ty8xqj0WA0LC2p2PlzATQj7m/nt6sB
	 bSh06t9ABF+sPNjTePIHYT1XZtCfVzCTCusQoIzND/lAGtgVb6YKqFNcAs/ltZ7Rb0VdZ
	 FGLplYuMEjUcAjiYojSKF0+rG0qAQeKXU4IKY7mZ7+7Ex2YahTLxnj5IkGdosMs29+pNs
	 xuzpfiZ31P/5Nb8HS/AGWNDBS+9pbQxpzdqfo6LUtiiP8P+8IKpIbZZbT6gQTg32BFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=uNnTwnvfGGDY7EZWJ6jGmd7Yo8+8GdRztiLyX9f1/cY=;
	b=jJYnzc1tqR7P+IdqMwSpOz8gVNt26eoDtUW1yUhzC7neiEUwaXckaH0sYuwIYJJ8xYX8
	 qf8sX/Qd3ywjt0qI4bUNvDUaT/4r/6tNjSnX0WgFAUX6SkuFoPzic9rRCb5T4gbICZtU3
	 /O8+nm1jCvQv3H7zNfRTRjfOp7ccT9txpOFC/cxxBqT8lpKXC+Pf6O6y15IEah8Fvyx5p
	 RrL4Pzz78eotWLVwUJU/SGku9WfGn40mQSKufEwBCnTi6rUI1aas1TVW9AsqMNJZBPzwf
	 leCwcxB0t/TAkfPcrMGnilsjTcuI1/3G6a5A7/Ek65XBfcOyb+hDywR6fruFTtJ8bGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YTyEX7gt;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A001606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 14:41:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A001606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YTyEX7gt
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f157907a7dso3117356f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 06:41:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798728091; x=1799332891; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uNnTwnvfGGDY7EZWJ6jGmd7Yo8+8GdRztiLyX9f1/cY=;
        b=YTyEX7gtVYi8FUZoXiWmrA08GrwjXMqbqvr+XQJywfb2vbzQIQXpASnmk54fU0m/rF
         OHdlXQoBgA4pjSQ18YzSV/oV879+PJukQvzP5pizxFwyOaiU3et1or68ne4TH+ardl8P
         SY6jKvaSVD/rgEjKV8GF2I5F6iezT4Vo60Iwnb5uLU9BE0Zk9SwPK0LbEkx5EW+pBtGu
         +Sy6PnxEnetLE4RXc4Bf5eBY05RrmUmy3pdvvSPvtw5wMj/x5USls/kS+vpJE5oxKYJv
         6JpziObuJulPAR//vWYzNdFOuArI3lHFgc6hR1ejaV6O9PQJTRkcsnqsNhB/GcOuykFd
         X92A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798728091; x=1799332891;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uNnTwnvfGGDY7EZWJ6jGmd7Yo8+8GdRztiLyX9f1/cY=;
        b=BeRzuXkdM6xnY+aFV8g3EoOBwYOstADsbF26hfhnwdgU62WL6NY0a0CRLbvZT9xDi5
         oQmxPPCvUVFBB8Sgjq2VQK0irzwOPLD4EWR3/vfz/SRl12tWTURK3MhFhAB+Raq0zNEh
         jv/f1nod/a+T3H9nc7j8lpY29M8YEeKIBgComOC+RDsbUssoj/Ife2sozMaEGZJcp9u6
         tdMxkeBPjrEm0/yK1mruB4U0HT8HvO9zCBGTkQ8ohujqy2i9vLTqTppebt07raN4wo2A
         XBxrh4eY9Bl+0B3LulwvcGvgOuOFkJzgzRvyyiSR4+KDvljGKS4XWbei+GoNx99Hp02E
         U/BA==
X-Forwarded-Encrypted: i=1; AL+hErEeX0RoY5WwaNWl51AOig7Ym1csuLIhs90/CN6fUjwocPWv5AnPFfSJMv6dYVmK/WLXy+JdxPjiAvlWt9w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXC6PWOJW9cT+A9qTdGsIRJSrZBYlx9YglgRPIn3WHLgjkoeEZ
	EUjUvnMR+DfHdfJSg2Y3Rbne+EcY7zN8bafguW55vKPNiKmE/NXxg1kV
X-Gm-Gg: AZFdTZeIU/VgBY7YjAJV4MgNRiX10jFiPqOOaDbeuHt1EVr27cjzd3PfCHQPh05A2j6
	Ock7YO9GyJyu8LHyvNvqu0I8KX6j+Qkhw0JX1nH/KvkQ4DwT8gr6STiq45c6rnVmiM6ZYtjfNdj
	yKiFE85FQcU0OFir8v+12wI5+p/ZnBzZUBwRojerdtMjK8HS6MwpahYqNDmLAa70seZksgvXz53
	1OBpjCZ4t/XHTVf1ADHdtJeTmi/wt2zdqA6DfY8QSGHwcQdIOXGfpWhRBW0j0vszk6lsLceoxbB
	uCAqpOlpoUkegVYyxgpDdpKAdo3G9uXp9mXEc9Lq9XDktImoEAN2xojejS1q1mTGYRRG6khY157
	RWuoYawBr+I6qO3t2Tg7cNGsMPvYgb7SUJ04+HHKxlVdJoo5qpAWO1la3xjFVwCStg8WwOO5BNy
	Vo1au5huV7pGsQiM1kxttz2GRCR4rL9nFHTRYmhfCfw9wd+l8Nu0aVGJQB2LjEtobWKQMez42t0
	chHi5FVtF+davXnnWR16W90HmvfI2Cfia6e7gSQ2NH9nbo4t/4IH8/bxks7XfZ02p8Txo7sOvPX
	zl7an+/bOrnVzx0gGfHGeG5lrjpSO+VuR9fQvkg4kpWhrV2AJepe1hiqYF036rU3d2ZD1jP1uz5
	UH/tiUdgmbVF5aJAG9LB/2pBpxZ+b/2biVTJgxs3pCIX8FfWvRRChUA==
X-Received: by 2002:a5d:5f47:0:b0:4ef:f30f:28ed with SMTP id ffacd0b85a97d-4f00e1e60femr46161494f8f.53.1798728090747;
        Thu, 31 Dec 2026 06:41:30 -0800 (PST)
Received: from jp-linux.Home ([2001:8a0:f59c:a900:3d08:6abd:3676:d81c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm75844127f8f.58.2026.12.31.06.41.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:41:30 -0800 (PST)
From: =?UTF-8?q?Jo=C3=A3o=20Peixoto?= <joaopeixotooficial@gmail.com>
To: amirreza.zarrabi@oss.qualcomm.com
Cc: jenswi@kernel.org,
	sumit.garg@kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	rahul@summations.net,
	anup@brainfault.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	marouene.boubakri@oss.nxp.com,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	op-tee@lists.trustedfirmware.org,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH RFC v3 4/9] tee: optee: add RPMI shared-memory and parameter support
Date: Thu, 31 Dec 2026 14:41:22 +0000
Message-ID: <T8-RPMI-review-p4-5f932228c0c3@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261012-rpmi-tee-service-grp-dev-v3-4-975b574667e2@oss.qualcomm.com>
References: <20261012-rpmi-tee-service-grp-dev-v3-4-975b574667e2@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Amirreza,

> +	rc = ida_alloc_min(&optee->rpmi.nonce_ida, 1, GFP_KERNEL);

An IDA hands out the lowest free ID, and the nonce is freed when the
parcel is reclaimed. So a new parcel can get the nonce that was just
freed. If the firmware reuses the parcel ID too (I don't know its
policy), the old and the new parcel have the same global_id.

The changelog says the reuse is on purpose, but this is the collision in
the spec text Jens quoted on v2, where he asked for a new nonce with each
parcel. Would a counter that skips 0 do? I think ida_destroy() and the
branches that keep the nonce could then go.

I only read the code, I haven't built or run anything.

Thanks,
João
