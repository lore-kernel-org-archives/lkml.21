Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270021;
	b=jMym9fj2jcf3dxgwoVbklSb7NzXfZsniI0lx/KXEU5XTHWOku00n+B2JrACxITeXDvfi
	 a5i55qzY6FfvinYWILO/hBdBJRVK2cR1Bkt8zZl+wj03fAWUj/UH/Xw/YCewW4UDKSXlJ
	 tbaJEv7FukYBJX3TEBu6h8VMMnb8JCbQMtDYl8erLrrRKHCjaYQ5/lFf+gbOQx01DY23v
	 jvc7cfTYx/MyPvpNbgd5txgPA4ObCX+mX2oOJWLcgfO86oKWUaCXt5HpT3GrgGn+G7N2G
	 Nd0jyx1rC4f7mo25udT+9rR8SfFFisGCaVCyFPX6nXY9wEm74DLl8tziB6fKKRJMmtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d3nHZ+8kNqaVWa8jVmtZa+Fb/mvEPfu4b5YX9qKW8Ec=;
	b=bGqwmd8RaFotKGMueSmyZ8mHmwoGbas6CzB7bC9IQibJm9ffHeLr6YbeUHULawaJnfA2
	 iNLcMGLh6EyjXQGaPC/uhZCpl/RxLvw7FwqnhHB2jN6t1hp5pruzlV8w0HzHMmHiO9vsl
	 hJoxhSkOtsE1lvyozwVY0Ifbz85UlMNLWNTZVMZVSVn8HvuP+Kp35ofnHUdl1KKGHZG02
	 O0y1iiS/sK05aWj5jR7g73Z+Spu3XdqnNi293+o2OL/W2DSeIpkB441uKM1c/PF4IgB5r
	 bRmURYl6D9H+/ttRKGhXTjFwlXlEDQbLUyyAlbPWybKtwp/wPLr5/tfETOyyrzy0eqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZrGOshLu;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4500B606A334
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:40:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4500B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZrGOshLu
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d60183f9so5282505c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:40:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797270020; x=1797874820; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d3nHZ+8kNqaVWa8jVmtZa+Fb/mvEPfu4b5YX9qKW8Ec=;
        b=ZrGOshLu55Dg50KkvtFbFuAQyGWje1aUs+2DYKU2VgAf0HzD+QTOFFmf33bmpCJKTS
         fOAR6fY0VRpW+kOWKMIHkEBnzF+5rgxHYPrWwgAIApZ7WLeM1PPk0ZpPla35YgTwd04l
         DwIukWdpzr16cjpEr51+OZxlUpbuyDcPun+5pSJrGJFm97j2gfo6br64C6adIl6wuGnL
         jWyr44ElzxaToUGzmytuiz//IKAEHruXv9Sshizij1YlAVRxj4SdA5Q3jtQxHcK1PxUP
         6l8+cyJdptdkCF/B/kzPyXoLB50ghrHFQ78gebBKImZxppair0MsVMyW5Rd+/EeI1Dub
         wKQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797270020; x=1797874820;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d3nHZ+8kNqaVWa8jVmtZa+Fb/mvEPfu4b5YX9qKW8Ec=;
        b=wxm+xSNSH9L5/bm8zI/eH55OnIt9fG+jExRTRe8zfTGJYwG8XCN1mLf4givoVrODlG
         gFD8quMDp84dERD2WrSXlCoyeeitBaTSLQEtrSFIz+wUXuAHBTyOf7ExsoothXGhvYhX
         /rBUr1T4qVykXzYADkq+HGUca+AHDs1V0zJwgaTcRnWVGeiAng2bvj6dPlD/LgYLLzRk
         Kaetg7lSlsqcv5C5nCFpDEuB3jwGNH+MKgRwD4XN4jpRuRXXPTa2cZiblTgrTGpzndZt
         bLRWy9YsDL0s94GpNW+t64vmPRIcSqDuU3P9m3wJrcPCe1sDnb8XNbIChq2le15cC2Ml
         y9lw==
X-Forwarded-Encrypted: i=1; AL+hErGlZgUALHv5lZ1XpTzvWzawyuLrduQczJ08G0Wo/Ip1mUcRej3wCthwE9Ja3EmIIf1ko90GSVjoo9R5Qic=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyhWWk9beySOHpo0DRBU7ue8sxiH4Rj7OUq9vkwdjAN6q5dI0/
	IKfSoGU/FI8jqd7ox5ABm/AY269fEZ25+2V945HoWiLHJJCdvGVzI66D
X-Gm-Gg: AZFdTZe0oDTqnHcZVhT55IEHbCxMx4co6rgDx5oVoW6rwkMNJGep6D09Z4IZ9rWTS/q
	szvEC6CGPXMXujf29ng3RiBz9QsPsACGOQH91xBm6tikqeizOogkU/JtkW34wVyzfV1C6qpG3Fb
	ITJ26Pu3S2IritwJ2Y1D0+TNTTOkhmPJbrVrEFF3ZK8rGscgeqLBecJni5PbEjbPROTcjH8emdj
	OMHHZsTM9VR2GQ7yv2i16vZoR4bot/Xjz17cppwlEjKxmvlMN/Xcf9hQYi4tckKjqfn1PCpovL0
	YpnNrxIaKG6DFKtUrHLH3QIvbGmVNNmZMjQA4BdcEA8sVR2MErlv6a8HJgRHYSj8HKaVhtz9Vvo
	9ouOA+L420pcJZspm+kXWDFht97lM1OMsJq48ZrLUPn8RfU95D/2TBJWmzeQzjlZmay30JtrWR/
	sePZrVfz4UFcF4XQ/EJmGe7YIYCpICuuq27pqEQ3ozvN82zaOMeWnPk+9qkEDEDq+wsc/lBz0VU
	9YbTGp1alFyJhojnwA76/fl7f+/qU+fth3PEnKQwpA2CQZgidvRrWn5nzeJwO+TXw6UfsvvNpW4
	TpDGvgbzWOTFueQhdIgz5lckExBn8csfNUHnCTdVDLK73Oo5dFoRnzW3P582H9khlxDSS6uXAfX
	VS0ra+G5h8RTw5001jcETDFRJ4TMxDFj+kA==
X-Received: by 2002:a05:7300:b584:b0:386:c6f9:b56d with SMTP id 5a478bee46e88-389f6341b3bmr9445494eec.16.1797270020358;
        Mon, 14 Dec 2026 09:40:20 -0800 (PST)
Received: from ubuntu ([110.9.142.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76dcca8sm26716819eec.20.2026.12.14.09.40.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:40:19 -0800 (PST)
From: Sang-Heon Jeon <ekffu200098@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Frank van der Linden <fvdl@google.com>,
	Jiri Bohac <jbohac@suse.cz>,
	kexec@lists.infradead.org,
	"Liam R. Howlett" <liam@infradead.org>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Michal Hocko <mhocko@suse.com>,
	Vlastimil Babka <vbabka@kernel.org>
Subject: [PATCH 1/2] mm/cma: fix wrong reserved CMA size in log message
Date: Tue, 15 Dec 2026 02:39:01 +0900
Message-ID: <20261214174009.95841-2-ekffu200098@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214174009.95841-1-ekffu200098@gmail.com>
References: <20261214174009.95841-1-ekffu200098@gmail.com>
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

cma_declare_contiguous_nid() prints the requested size, but the
reserved area is rounded up to CMA_MIN_ALIGNMENT_BYTES.

For example, cma=128M on arm64 with 64K pages prints "Reserved 128 MiB"
but reserves 512 MiB.

So print the size of the reserved area instead of the requested size.

Fixes: c009da4258f9 ("mm, cma: support multiple contiguous ranges, if requested")
Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
---
 mm/cma.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/cma.c b/mm/cma.c
index de35cfc02340..a380df91417b 100644
--- a/mm/cma.c
+++ b/mm/cma.c
@@ -678,8 +678,8 @@ int __init cma_declare_contiguous_nid(phys_addr_t base,
 		pr_err("Failed to reserve %ld MiB\n",
 				(unsigned long)size / SZ_1M);
 	else
-		pr_info("Reserved %ld MiB at %pa\n",
-				(unsigned long)size / SZ_1M, &base);
+		pr_info("Reserved %lu MiB at %pa\n",
+			cma_get_size(*res_cma) / SZ_1M, &base);
 
 	return ret;
 }
-- 
2.53.0

