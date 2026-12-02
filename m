Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245699;
	b=w5q+Ilv+x6Mb6tcWAHGa/Mian+Wg8AWRXqztOJNorgb0Fj2Ek9cJX+pmJkJxA3kjHTkP
	 DiabckXvbAyTvbgQOCMzYJ4z5h5ddg8EtgpahIkdy16bjUzLfkkFo9XsLETzNPeqw/fjl
	 RRLrEYIBkaekXT1UQbopANkrSCrR3ZgpdZPuONtL2jBXcyzGFwxN00t7gXVv5IMEiPdD7
	 eMnEAm6qL1AGHk2T8WeYnjl+EA8dySYYpxJRivhoxDIG9eg52nhtH4Ks0fLoLJhGJt92d
	 Dyy9x7gmF1M5nKPdSG48ITdyeLr27CU0u5NAe2hHvYDAB5UtaGrjcl6oDSQbbyMs0CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LlanJhz9kWnMNFq/9WaH96L46bA0MbzQCo6gcRBBQg4=;
	b=OtFD4VUCvEwACLxiii1WbPD3JNe949CMU9V7FZ0i0Bhsc8rayrPXjKjARj40/3T8VL2V
	 z/PIGQSOY8TIFPwLPpavbZeGettXecbrySSVMcU2UVwP2ZMdE5ubxQGOCzVpfgvfv/Lgv
	 hImpJHDieEvpq29L/FWSZr8g7RcZ2Ed/8MTur4p5ja5GINJvDwn2sZQPCwcROO3kTTqiW
	 eGJ0tBaC1C/1Ihz3tol84Q28OEv/HlnW9Gixd+Y2LfCqBFDPVPfPW9W24s5z7KvpW4H00
	 oyJ+/vVp6j+SbGeEsaHfPd6JXWZJJnwKJ9YS7wiSnZGylHn0yUjBdVc/AhRmJ52Pn2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dBeDqyon;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC218606A32C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:08:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC218606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dBeDqyon
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-5365f9a04c5so132792031cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 13:08:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796245698; x=1796850498; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LlanJhz9kWnMNFq/9WaH96L46bA0MbzQCo6gcRBBQg4=;
        b=dBeDqyonTKP2MWmuEaEFdXmSgcIb3L3DaXLcAMf4LeLlgQkEWA+cHEnsnJe86xxFrw
         OuQ3Gp04I3g+hXhXiKFlJ68an503YbBs8EVBoQhTz4dUAxJgIXsnaXInfJb9iXQcRKmt
         EL4HBvi1eibah7BD39PIXBsPvr7q0rrq7T4j6kJJZzOOgSImbS77d7PNxShxzWoRL/th
         NzLdy5M02hXR4W39EfoZLjkswz08Ib/3J51Xib922p42/hnhTu0mXEsN8nFyogB1DYPQ
         xqSgpkmfHpnpfiQ7d8ZIgfIPWCJi34dxno2rzTsfqTmdmMA1Hgm4MeSUTStyvUhYNOPS
         CgyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245698; x=1796850498;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LlanJhz9kWnMNFq/9WaH96L46bA0MbzQCo6gcRBBQg4=;
        b=y1ifai3sXNx5KBU09cKeJ355joQ4MUV/inBO4rdyH/LjGxSy2fCL2sl5cre95ovRYJ
         d+Qjau4QsTv4sPUMXFvaDu3xWWDHt70LbQk7UpBVbtwLpzjWKsHRi/ax1ESysJkT/tET
         LtqOpzgIJA8J7FVXtCNxiwKeilbXv8ImrH+rhaiz6Dj95JefLv02y9lVkgUrMK9kpmJR
         OFyYQpzhucn5E0X48u6Lr/ffKGWDyScSkOvs8WYV3Nz4Z2Y7z89+W3PxCtCgQfSyAPxJ
         Gx2ab1M+Tj9guRNC52090Zm/SFmQ1xRy+f5GU4UezzJYc6MhaxsPB/agDCOpvT3+Wfq4
         +Wgg==
X-Forwarded-Encrypted: i=1; AL+hErE0VRj9XGh9G/VR54iifhe5cIx9ZsJqfTY6No8Hv9/3XBY51gMvkWCtXqrcCkWJzySQ7+IMqQWJ2ajQbt4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+xnGYvuBm4SMtvby4uVy3d1gLfE8MzErIqFG7AlBfRfl+13C9a
	lhsHvggaIPQgZ75tXyYmOnTNJoe2YTMY4v4dAlas6jDr6U7lSHZAit3U
X-Gm-Gg: AZFdTZc0xKUO+4XA4XKkbaoFWDBhsoqAUss6RKNx7TNp8nx9FU/KvdvTJLln98w7G54
	dQbAmjqKhdiENdtV1yVukYIeSY84sQj8FoT/mM0sQ3EAV0mi/9sH9F6TBrXkALxGjEmUOWFNwZV
	YK9vEu51+QH7A1o+BefhKQKEN0q3BjBIEdcDE7/aGncFeytAi24GArGQk4mBBdQVDbHAossH5gw
	DQuJd5oaSr4f29qKACg8IxRVQu5y71D9aK8eZKwpT1rRl/Zr0VWKdYoNqajcwYDULevY7eCpMeR
	AwxJlgzA9MsxYrlBEDGfs+AW78hZsUQZo/RRza/GWw+i1lQl4A7JENcB2MS57DGQ+P65tpk/Xyb
	ECbhd2fYZfaP5R1tenRQud1WT2gcosm1MZdnYHJNodMpDQvwXdZcMo2+0vYqFE6/C6PWyoIfD6O
	6RuqQzDT1Y1iLtavUvyg9cN9OroaCkhiLxn6o1TNuk7T643vZQLn771vwJ5/L0r78UMXV856ePP
	7gmJsWxIPvf6yYICjbzKBhkQbnnhzPI3UwTjGUcVY13mkY0Nq+RSW0gKcMkGGw8p1JS9m7g7Kc1
	v2t/iRfUSuW9LF8ui0XrPndK17BBxYrItkZ8dom/j2aNUQTYZ/dspq6zOefBtY8JU++tRYdmXW6
	6foiezRNe3GIB4qqGsr4tLTfLfGJlaopWFQQm4SE=
X-Received: by 2002:ac8:5d90:0:b0:55d:32ed:38bb with SMTP id d75a77b69052e-55d76a5af68mr800087541cf.42.1796245697748;
        Wed, 02 Dec 2026 13:08:17 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55dbeae112bsm193696411cf.8.2026.12.02.13.08.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 13:08:17 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Christoph Hellwig <hch@infradead.org>
Cc: Carlos Maiolino <cem@kernel.org>,
	Ian Kent <raven@themaw.net>,
	Christian Brauner <brauner@kernel.org>,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] xfs: don't drop inode32 on a remount without inode32 or inode64
Date: Wed,  2 Dec 2026 13:08:11 -0800
Message-Id: <20261202210811.24170-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <aw19_egsgjLuYM1Y@infradead.org>
References: <20261130001917.56901-1-evanfengff@gmail.com> <aw19_egsgjLuYM1Y@infradead.org>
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

On Mon, 30 Nov 2026 05:45:33 -0800 Christoph Hellwig <hch@infradead.org> wrote:

> Looks good:
>
> Reviewed-by: Christoph Hellwig <hch@lst.de>

Thanks.

> Can you add an xfstests test for this?

Yes, I will send one to the fstests list.

> I also wonder if we might have similar issues for other mount options.
> Do you have spare cycles to look over that?

I looked.  xfs_fs_reconfigure() takes three things from the options of
the remount: ro/rw, inode32/inode64 and max_atomic_write.  The rest is
only validated.  max_atomic_write has the same problem:

  # mount -o max_atomic_write=64k /dev/vda /mnt
  # findmnt -no OPTIONS /mnt
  rw,relatime,inode64,logbufs=8,logbsize=32k,noquota,max_atomic_write=64k
  # mount -o remount,noatime /dev/vda /mnt
  # findmnt -no OPTIONS /mnt
  rw,noatime,inode64,logbufs=8,logbsize=32k,noquota

I will send a patch for it on top of this one.

Thanks,
Yifan
