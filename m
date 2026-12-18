Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.198
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797593522;
	b=W3quMxzoy4e41MjQYHVGUQS6FYRkwx9l86DGU4fRD6tjVjLX0Z22/sPIA0iL6QrLYNyY
	 R6ADoAzBAWB1qGnJbI5uoquAJcgGaO9VWhBQNDXhCrrm4ntWz3vzYdDLwviptZwvMJxFl
	 0K/CnLpfAUIRptXUEb8//ER6VhMKlSzTAa5h3acYHS66rSNXOE+C4pumAo++jBnL3MZTI
	 7mOKTjQb0SqFe/yHXpzwCWMg7EGYYo5tOiepQJUfLQOd1MgNP9RP9l29UO3jkwuWk+ITZ
	 yW+VOWGwbxhqZC8vTVuwGq3w25B7+hQ7a87gH9Yif94Cap45a9Mm/4RJjm2SHIh09Ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=HFv6Ebj8fzg2brhKQL2Iy+avbrO8uOmuDPD1/zHxl5o=;
	b=WovD/ko3Y+zpjGwCjLwVNatRm+St9x3wZrAG6z+WlojETxAnseWWFgi9zPpvGQSSAkHQ
	 EelgHOC4Pz1UF6g+GxkgCmJbO5Pp9BFXqLyJcRnWRc9skcZpPxB/Y83uDh7IZjvat+XaX
	 onyYd6Ky8bmqL2/w8YitdhCIJ99JTvANHHB154YtZnQCkfof9io6zPO3r4cI5i1P/zRYb
	 1JuBQe8Dm0xdH7hvJmFn351hHdevEI4zlxV2ppNsVrLVLz+GoCwor9Q5Y1BXD1FbVCpRi
	 tkylCUjbyBcw1aJqtEL0hXezCyVmgZ2gn6aW+z/pijiZmwuZTSTWaVBJsSqQYX52pHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G0nbR5rJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.198
Received: from mail-oi2-f6.google.com (mail-oi2-f6.google.com [74.125.231.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AEEF606A686
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:32:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AEEF606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G0nbR5rJ
Received: by mail-oi2-f6.google.com with SMTP id 5614622812f47-550f311b527so389377b6e.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:32:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797593521; cv=none;
        d=google.com; s=arc-20260327;
        b=KP78OOehCxD1BZ6z0YeVRHwiEIjt+DMc/f1HImWwrZOoE29q+2wPapvMN4cjZZ6Z8K
         3St5NgxrWpXztQcuyY+eY4E560fxDNjH08PXGNfjUfh6NHP2jtsh4SS3IZEjoduGz9h0
         xOaPi3moC5+wB9e61qhara9ykgsAB8vUecSVwApapXq5HbizNYxe+XO0zmWX6ihHZXC/
         y4Bm5oRzLsflT+g/yrs+TO3wEgk2r/RVqD2BAZ3XO+GwRtBi8SCJTDyqDMCZKKI95fXR
         /s8BrUmZGHPgzCZ2yDObAljsyssafRcZCE8hP20nBRTOBKQjbsQQ9/Qjmf930OO07NiR
         Q78w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=HFv6Ebj8fzg2brhKQL2Iy+avbrO8uOmuDPD1/zHxl5o=;
        fh=hFyaT9SZ7F/kr2jNfLG44SDm6aVV7QSvG7V3k4dzH+E=;
        b=SeeiRUz7uwpZSv4lvxreXjrRV64waUvKUv2o/EXZHb4xd+5dkHXlVjQh/KDNAt055X
         uHojlix9YqQutkjbbeoYRlDmvZRT9To4iASyttCLve3DljRHlvv2f9pBnEUlWpUuvj97
         r1dOHLkMn4i8n2zWW3E8g4Yu9f38Ix+otJAX4tGukHhOuAXhvrqWPjQTm9uPy0v6JvCV
         sQv+PQudA1JAVsatfeSz9gSui0eIAzutlmouDIEDskiLUDIEhCucRwCvHtcUwt4SRXBp
         O6oEH6bW/30mca7mtOJlj49l6APv45naBFr/5WlVAdJmWmKFH5LImp+SaaUiVgkY02cp
         qcbQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797593521; x=1798198321; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HFv6Ebj8fzg2brhKQL2Iy+avbrO8uOmuDPD1/zHxl5o=;
        b=G0nbR5rJzBTl98iKUXaE+My3dTaTQUn/zgRVTF5oHxpE6zVUVIKcqi3ajTBILRRXzW
         icUmMAUMPkaFV4rPO9BDKS2jh8NTUmGZtE59frCpUWGxxD4ZCjL0aVHBb9jktbvM2+8Y
         sCwqOc5DUf4DvG2J9fsDJ/yDR/NDp38GP0aISVSeY4lEdEdhqirgicu9Q1OWOlntmyrk
         q0hT/1x3pSiNMUVl17BIVC1BNuUSv30s1wTI8ud4Ky7cpIYssobJUiWL9YMZGdFU7fBl
         wlFtxUi4p3kq4jV6NsVoKcMOXJ4LWp3u0tKEsxae8C7TRDtsRhmWHhcF8GvlqAyLmuDu
         SOiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593521; x=1798198321;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HFv6Ebj8fzg2brhKQL2Iy+avbrO8uOmuDPD1/zHxl5o=;
        b=SBpXmDpVwQA+2/LKLM5tYbrBq2UkFZND2iSRWbCqjvlW2qXnKWDIxJDf5I94HzO+Pr
         dOecteHvpp3u0x9ZS664DxRadqFl8zEwgdYx8vTYt7rsvn4DJAs9Gb6abL21mv1pZupJ
         pPtIXUR0UeLHGkznG+CLUF+mmvkCe1A3AmlV+iELknifnZlM7ZlqwXXPReYC1bwih/o3
         Vbqw+Vqy0vxZ/6SUJV3clJGy4gUbOJIWtesbHbGtmOZevfhyaucQbM0PqAmggKNlh9H3
         3zdOFI35TN4oZdh0cxyFN8Ofx6dsbR+w4+usVWZGslpXcxuovxpbGkffsBrziwOibHz2
         zxEg==
X-Forwarded-Encrypted: i=1; AL+hErGRn6nQLWTBn1crPPAStJxMub41HGd2TPz0JpFTxh4r9LCDwfN4Jqu1ivS5EkTToJEtTlQxRpA3kI4aJgs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDfLabJ1ppn8CWXLjVYhZ2SXihVutgFQeVoTj/rcQZR0mcwhSL
	wi4Cc9X7ByEqfwbrcsEyREZXGngu+LoqJqFbVvIW7tRwHAJ8XXdjyguDNEdyY5+A/Y/8se7njpH
	XXRWo6OLmr7PuaVvtx4RMOzTri+DTmrvTZYCZnV55DA==
X-Gm-Gg: AZFdTZcPeWHOE/l2spezYofegnXbBjAALkNstbPt3s+eLh0U0NQMDsFD2r3NMUJEIJL
	CQa2lDbGjs25E24SXjEAmwvallSgDySYr8EQjgJFpc2aZ9HvJZ///a8h1hE8swmr6dk8TUzYkxw
	xyusvFoor7A9WZ2XcLxLEF9QPLWG+wTLDCeQTPYx70sXZ2A3lpdmDHzhmElmv/sGxjUBg7DhmIZ
	/Cs+lt/8WUWKmHwMpaodFtYM+bjKPj/BR/kwaQ5X6McUd3+Sy3SgjaQFo/qq6CBRUNXdHRJ0aaS
	/naQyNE4uKAwNMIxnMw+78mAHeo0lL31zJWbOn1RWlusWXo9hSWa8llzitAN/SV9eZmaq7lOSwP
	5veK9hDhc60wQHXGRt7c+ezuDXWVX/eFR5wutdoEm/kDGQWcVqdQSHqsopoiv/rPEXjV+dbLIjT
	cAYBsUbQhhvGmNjuwhlugnyIoVUjQagUihX4PeoAGPGwYKEeGbFilQdEgKOMRmbEOD9a+DSWlt
X-Received: by 2002:a05:6808:150b:b0:53b:30cf:ba6e with SMTP id
 5614622812f47-5826e8813demr3672886b6e.1.1797593520951; Fri, 18 Dec 2026
 03:32:00 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261115103845.56074-1-dennylin0707@gmail.com>
In-Reply-To: <20261115103845.56074-1-dennylin0707@gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Fri, 18 Dec 2026 03:31:50 -0800
X-Gm-Features: Aa3M54qSFb2aSro3uAL5QEcjo08D5vQgxhKBn9g4JYKqAfQlwkhc6NSCgZC-cIk
Message-ID: <CAGEkeHc-3M__BSMwvpofR8n=xgUZvufU7rt6k5v+YY3hkYXSMg@mail.gmail.com>
Subject: Re: [PATCH] fs/ntfs3: disable the 'ads' mount option by default
To: almaz.alexandrovich@paragon-software.com
Cc: ntfs3@lists.linux.dev, linux-kernel@vger.kernel.org, 
	=?UTF-8?Q?Cl=C3=A9ment_Smagghe?= <cle.smagghe@gmail.com>
Content-Type: text/plain; charset="UTF-8"

On Sun, Nov 15, 2026 at 2:40 AM Hungyu Lin <dennylin0707@gmail.com> wrote:
> Since commit be310476e886 ("fs/ntfs3: Add basic support for alternative
> data streams") the 'ads' mount option is enabled by default, and
> ntfs_nls_to_utf16() treats a ':' inside a name as the start of a stream
> name. Existing files and directories whose names contain ':' are still
> listed by readdir but can no longer be looked up, and such names can no
> longer be created.

Konstantin, gentle ping. Ernest Borowski hit the same problem on 7.3.6
(see his reply in this thread), and it still applies to next-20261217.

Could this be picked up?

Thanks,
Hungyu
