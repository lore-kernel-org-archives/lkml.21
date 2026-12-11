Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796988957;
	b=YM1SQ5xocfCrh/pFbU7AjCEuM4/9rifypB8OJdxWl5792ej0rNYrDIi8hed6Gy4HZ5Ks
	 irl0xwB6ED0TZv2RMhiLiK2J6BSPQ9S7lrSIzZdPJ7K7t2uQ+NcSAZ3CVi8gWRjvvdByG
	 dr+RAFpCcQbx19Zj8DKtEe4UMi58wQmmGC5lzFBBr66EiSo+hFD38pSYu9NafjzkIUy0F
	 p1oRQk77sxaaw3j96sMtidCmmBunGYWYOszNk5Anr8XBgPD+/WyuZeiwuRPw9EmJAnmJS
	 JqIq4zo4TwFCo/alRW7XCCBPHlbI49ENGspMibu1BNi9fvR/aP9bhTjwwd69Tek4nsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mCaEwyaqyi/0ASym4y2ptMPsPpcZH3cwtMfA43DkIHQ=;
	b=rNjjlWzEXhT+PFubBqPkvGkaAPQRkL/uzh9GHHJzwjO2hOOvb4TAjUer/9OSZF5iPAKj
	 Dqk77ZIIo3ky2jGT5ct+wWAML+tgB0D/smBWYEP4NZX/OAIg3E/LTP08oWJ/68jpFgj8S
	 MWL9zTuUgcKrh8eSL9am2ryR/0lEPeoFF0SGcXpXS0cbtThh1Df/6WOcTdfQICGlKzPMN
	 ayNxxfMzKzMvbdBmjZ+o9gb5L3R5lmroX7HouUPwKyTKoH8/UD7U7Qy29U2tfB0/kExcg
	 rU9Iy0L1gAH74Uqm217huuAAaJHnVNnLavEyYSWamdlCdVgCrKeQB31PR1CQyGEVIKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QL0UOelT;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80173606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:35:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80173606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QL0UOelT
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-491846221ffso442446f8f.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:35:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796988956; x=1797593756; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mCaEwyaqyi/0ASym4y2ptMPsPpcZH3cwtMfA43DkIHQ=;
        b=QL0UOelT4y6Aq4WYpQ1bS44cDY8LE1FUG7jzRXI3sYovFsQ22j1iyvwioRKX4VxF9l
         EbyBq9cxg20lUbd0OxwXEfBpxUjza5VFUmaXAbn2TbmBj85gXMDtc9NqH9C3tBs5f+FG
         khjjdTN7Th9mc0imjLhzaxTtWhwxNdXJZzqrnH1loARpPz+dWhP1ZJEQO6x7ij5qKE33
         M8pYcJKLMkrjus2uPiDh+a8zefPn2o+Ks82RKENd4+wteWE1cL6qo8As4ZWO/jQhQ2je
         6cUFjwxbGy6dBJocOeE3Xm6gkorE5b4oP6A2YVaSeT/x2ywhRFPNoocGAM4vbJ6XK1Rz
         4Z5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796988956; x=1797593756;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mCaEwyaqyi/0ASym4y2ptMPsPpcZH3cwtMfA43DkIHQ=;
        b=wZZ3xMd/6O28THD2dpbFGMXkJlfdTyYkH2/iWiBpaVS63lUzbq6NtXYzQ1c6xZZNG+
         OGLe5cmFad3ZY7Qpw5BYB8mdfTd0Gp038kP9ov/kxMkrB212BdM9hzXHEUG2naFkmpzp
         NR59MKSTAdllRhhvS4XQUIdMbqWb1tCWntp7V80Qr7PLtJL/F3XWqpWgFerHpCM8/vkI
         n3+ptw/zwFsheindqwyxsKncVtwKYCDbnDjE6E9rKbL1Xo0ml2sN2buHIuTDXEe7Aghj
         VpbrZ0Aj84uvRfkVxPT/ojNXfmyKrIG5zBqHhyG33FzOCedseYJS+MtW+uujyh1w/6C4
         7Rsg==
X-Forwarded-Encrypted: i=1; AL+hErE2gRvXI/2EIrQEI0WVBLRIIVbzRSZb/HpGC6ceimW89tu/fcG9S5sx5R+EHdL1zCzhvQNxtI0uKqJyaPk=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6vmoobrWAqBzYOfY8KS6WAc5RRUi7Z7cwZcO1CiTDoEpt/Yf5
	IexBOWFbemqOkBq8/MLRY7N+9RSpGegFmwFIlfgNBQKpnhZbrfMxf6oC
X-Gm-Gg: AZFdTZcL9Bqx92c5U5Ogjr6eQYNNNfd83Hvbp2AQIk9DmoF1+/ZF5TDBGQWm7gK9uTR
	SUD/3cuUNOqgvvsDyC0zDU+eycXzJwyHzMFdcsqldPh8hXRsSo995awTfSWszNe4kSTArnonXyV
	9P8T52zufAVj7dish6H5V+IOEZ44OKJjh4KofsSw9+HRPGqw3fKuIanG9k8TdG/9D/9Se2W03o6
	JOHqUyhGXuW200GHzX86J5prU9tE/nzKzIlR+8U0m9VFis4+bQecNCk8j+4SzYLrP5M0OVeRlPt
	qNjFWm29ESg9WbHnlfc65TIIhqySgtCM22JpAsE4oVwBVAlscaF6HnnMiMwMu8Cld4WiJricxBm
	UhpaRItqtQ/2qppBxW6pabstuUdl0Ai4E3s9eZyaEU7hDLTeALblUlBG3ujUusXOxVLFwtAZDjh
	ZZ6ReMq3ZPQpdziJRJDlNN0mbOIOS2kBF/2AJCe591FJ3l7JW2HvaMLcE9bEByBenPybfbGF3Lx
	8bLt7g+7OGHIsB3dHkxIIjSQ/sIGRBx3tOcQPivZgdjuXhBd9wg9j7Xw/xXHDPYaFH6Jy6hVmiG
	2pKSfrzg+mYXmOEzVGh+Tb8MzH3B9W370+g84hYmMFJLyzYFy4Q+M9oT3tI6Sb9mu6kjUKY7ry/
	u
X-Received: by 2002:a5d:5f50:0:b0:4e4:3cc1:d565 with SMTP id ffacd0b85a97d-4e43cc1d5f9mr242675f8f.15.1796988955761;
        Fri, 11 Dec 2026 03:35:55 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342fc23f8sm5339930f8f.51.2026.12.11.03.35.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:35:53 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: richard@nod.at,
	vigneshr@ti.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	lkp@intel.com,
	oe-kbuild-all@lists.linux.dev
Subject: Re: [PATCH v2] mtd: cfi_cmdset_0002: point() only through map->cached
Date: Fri, 11 Dec 2026 11:35:51 +0000
Message-ID: <20261211113551.3798996-1-orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179681337719.2394714.10900429171974972380.b4-ty@bootlin.com>
References: <20261207081122.1626801-1-orgads@gmail.com> <20261207192032.1839464-1-orgads@gmail.com> <179681337719.2394714.10900429171974972380.b4-ty@bootlin.com>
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

Hi Miquel,

Thanks! mtd/next was rebased after you applied this, so the commit it
fixes is now 3f633d7f4f88 and the tag in 630e1e5cf3ba points at the old
hash. It should read:

Fixes: 3f633d7f4f88 ("mtd: cfi_cmdset_0002: implement point() for simple linear maps")

Orgad
