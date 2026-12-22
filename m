Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797906365;
	b=foFFxWZxyi2uqc5Z5UM93RZ6QVg5XYAChmyJvGwE5UvfCsdd/13nMv1lKqIDbgXZsEmv
	 eSfg85VISxez1UQYC72budQGdxdER2tKmp711UOsZVgw+cbrrVmFmw4y6ZWUsGsIUug7Q
	 uyy/p81VECxziccw5ffROBzXLCe5m4/XddpNSZja2A3rcYRlWf4YbdLBb7zabrC5hsiDO
	 E76kynT0q9AYLg4mv0PduE8EHOf4k/3A3b5XRYUd5yMDxLBZZ1DFJdjB4d2Ur94L+advX
	 puivT8HHo+Xs2JphnEdKL/Q6mnK0y7GXkUQOY9p/Ct8lQNykWRZx0Rq+D5egOzscO5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797906365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=Xi3lrLaWIU9G6HPh0olZqMZzSnLUx8q34/tNSFL1u+U=;
	b=UCwhgUs1bo2iHxt0rZTjcInit5dNk/ZaNXKRkDyHqhdARvYjhyO3V5mNS4TgO5zVlQcI
	 KFDXrkKEN53ejf4lZVJ/5E+vqCOJkzYQt8gLk2aNn78DURqFGA3VY2HLnNG/NYwCCfE3N
	 wW0TuSp+S8HhvfMqfZy41btsBJjuNhf4ac9iMYgKEfyltdw0QNK3Lp7fjdW6drygjthiS
	 HtANV0ob+CnoVi+D4G9dBhMiC6JID9OvOhwizc6ttNQZBH+0on3vFjlZ4mqIljghqsSXw
	 vQ85aLPnQ6Q5uY84GZXFfGe4chPA2rdfN/NNA9PsPHR1jUVIpmwyEDKfRr+1CRBZ7Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J9+QAA84;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F41B5606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:26:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F41B5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J9+QAA84
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38ac3fbf066so46381eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:26:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797906364; x=1798511164; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Xi3lrLaWIU9G6HPh0olZqMZzSnLUx8q34/tNSFL1u+U=;
        b=J9+QAA84IK6ZOG0katI53+lvhpxmY3JOU25veJ2fmIMghvIdQWr7D6p2uHE/CG3j2y
         fIhgguvng9RdsqdBLx2D6bMc6R0w9U5OA5ZAcqd6uQNW9OpRcGu5fowsn4iKgOqxyh02
         aKJZYmcsw80COfwjcys9fMiv8vik5rvo3K4Ue3kZTaD2cx22oxuTBaO/SMn4+k8XaeAY
         7aYtt03kCF+ezpkBkedX0/qG2R/2eDkO5qCwfNSNVJlEVS6aGv/4k5evxjWBFc9qnNqm
         01K4n9yN+kVCuD+YNdKZUqyy3cAMb9QhnjYAHhsVFNMOetmNQa3pw2SIlvMFB8MG4tHh
         pw9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797906364; x=1798511164;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xi3lrLaWIU9G6HPh0olZqMZzSnLUx8q34/tNSFL1u+U=;
        b=U5a4rwvY71zqrCpSFvGBniEeABE4XvzP5ufipA/6ht/X5eFKm1QMALzq6Xw1Jiqik4
         2l7QCGPyOl8tCde8ODg5xwB8GU8Ns2xxDWjPWu9H5KshL/YK2qTlY6ZwUQNrNHUOiIOl
         mCqoD5Hh5hVytKvrVTlcl17HZD9htUtkFcuh/XlNijwS8VuXvEWBBp0BTamR2BZid6pM
         LnRMbE/ga73PycVdVMTlFtXkHrkIyYlFnTPxd3Y9UVANh9iOuyUSo60rXdJwUp0tDn8u
         ORqMj6fxdWK2JkGEJjyKlI0AqLSTcaKLXkVoAgKKA6cueaeRIXb8yZ5ADvDv0q1aRPZf
         KE9w==
X-Forwarded-Encrypted: i=1; AL+hErEVWfpZQd/jmpGv+75VLCR0vJuyHxJciLLhB1I9eWLyLPURktYCQV5TYGpFhU8ATFCd6SZiuuA2VFizE8I=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3VDXSPiaHbLXRg4q8FRDoA65pYhw46aVOan7TdHyxj35wrodh
	RZqBlBY8U/lWxCpPDIa7BnMMj2hz0Omb5Y0L/ZJXWBbNh+TME//krSXo
X-Gm-Gg: AZFdTZdi8P6J+Xw0769j8fvtEVsY246wG1ryq1GK0+6+AXfcAPx8IonDQXmE+hPka5b
	3hnNjFDN0j+ULFBNnEH0/ANBIvn648vxecrAzcJse8DreVK9ygDwsYGIjmZ8Cy0Ihl6zAFqH1bb
	1tFh1HcpP75EguUXONGBV64cGKPq6HDqbeZ6PPkGJtOCjW0J2wSRxooPDZOr/JIB/L7ixAtiPHD
	wcxXfwUD0x5pfq2IdAnGghqMkGzolIeDGO1LZYodqOloUX2rJrTcQkj1qi0QDdM00SsO9DtnxUF
	Pdhff870z9kuWDCIhuEC72OO+XxzkB8ge8iBID4X1xaJmfr/Q6ddxA655IlhFWtG5kPCf/Gc7+w
	XjXcC4aUeh2acM+CpbSqwc6H2R2cB2y64W1HxLzCtVyB6ekXnUnE/p+ZURyYUIt1g5DNJ9a97VT
	fYeCMDYikIBNKmkpwIxcUDs4NSGiGu9wrOK5sIPK6aEgE/9SLv0j/OzOObeCj6d8vmy2kn9F/N7
	RKFIJp1O1EDPjNTr0P7gAvpFyTbANbTFx2VGmkNiDb0n+iQs+jK83UXBgk5vH3ToZR4z1zeyohw
	0nznAoFynXqVwxZOK20UQ2UN6W9cFqs=
X-Received: by 2002:a05:7300:1141:20b0:38a:b527:8597 with SMTP id 5a478bee46e88-38b27863d1dmr698769eec.2.1797906363960;
        Mon, 21 Dec 2026 18:26:03 -0800 (PST)
Received: from localhost.localdomain ([2602:f656:3::4d1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337c55sm28916438eec.10.2026.12.21.18.26.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 18:26:03 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Felix Kuehling <Felix.Kuehling@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 Christian =?utf-8?q?K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH] drm/amdkfd: protect SVM range walk in kfd_criu_checkpoint_svm()
Date: Tue, 22 Dec 2026 10:26:01 +0800
Message-ID: <179790636185.778303.9930371178327367180@gmail.com>
In-Reply-To: <20261212051511.208514-1-wirsbf@gmail.com>
References: <20261212051511.208514-1-wirsbf@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Felix, Alex, Christian,

Gentle ping on this patch. Please let me know if any changes or
further feedback are needed.

Thanks,
Li Sheng
