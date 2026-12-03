Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796332876;
	b=I5Kb3UoCeRknI2SA+X5MIf839bTAeWv7ztvqgIE9KsPnDhkE6CruHRFlLRCMtvPQnvUW
	 HjQTQ1tX7upw3eEBOkbprszhR6in6B8IXhSxinDIhmXYdOfPb61Up/AD1nVo4OakyhLxr
	 M+bMa+60infjtsbK0NG/bIqVJzeCA3x3xNCHTbPYBZw/3Pc/CLoUMR4RvGj58sT5FcV6I
	 EZfp9116isAYayaLeWq8I0ebFg43kSz3UfiU8rgQrPLHz/8U3fJ+EkPnVkqry2nvRO1fs
	 ffGvJq1ruFd6gk2urRZX/4bZfcHoQf2pQ2egBEJm4g7UZ3OdElwguWHbssRMlX4vWeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9gEyQdjoSf19ZJ5vj+IlvShQlFLTduCyKriuGl5E0EM=;
	b=FGDHMoIbwyZscqlqZPu5XYH/Zz17pk/wK/LjoRmvbXMqJm/fAoCHBXfTVWspOsFzYQjc
	 5nprBxjisNrOm71yLDr0ohi3WU7ibY2ov0A6kAr7yP+bppNmLeduFLpyqokcc6o7hpcZX
	 yCywxAKZhEfQXkKFP93KnQcX1Tf9QNjmmHxPDr9rENjgBWCQZU8+0QCwjY0aB10hctOJJ
	 5aE2RFF0KxpaUieUe1rscppxuDLPfTpirsGQepkXMJS+97w483mHw8ayf3ssFhhgjDc2F
	 0HfXrckUorFqf6kXu/OtmXtXrgt1QSiNNFm2VR1JjqhguLPbzg42jgAm9utbd2QQVqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L2e7DZKs;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C154A606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 21:21:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C154A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L2e7DZKs
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso337641f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 13:21:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796332874; x=1796937674; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9gEyQdjoSf19ZJ5vj+IlvShQlFLTduCyKriuGl5E0EM=;
        b=L2e7DZKs95mEAvSqixjIaT+LhzjTRZpGXkg54FyuqJsf4BP/7CYDfeBXIMhBw4Up7w
         bCD7mtj2ZFCAVjEXauzJonnbDdpbu/55IFmk10RPa/jjCIVCEu6tS0hG2jP6Bg4npgSv
         pltE5q3htpJ4qtn0zCB0l6M1+SZelxT1Uk3WjfgTOD3OYK8KCtFX3pVMGga2/50GBZwX
         75h9iRsw4zStg5jkr5slxeKu1zR6N4HachMIi3ESq3gKeTT/UuMtugX44HQpu7Mwz20/
         SS6+YGL02NhqkqbsjqCXeEr+pXcdrvY+hVuNGi+eqgxjFWEN/853G/3CvlBZwcFi5bXF
         vNyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796332874; x=1796937674;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9gEyQdjoSf19ZJ5vj+IlvShQlFLTduCyKriuGl5E0EM=;
        b=xcTBDtsQpqw6bodYix7tTdW/5TonoqW48jUuJLlEpm/bdxDXVE+Qh0s4EEtGr3Yiu3
         jpII+fag2XdpR98cIQLA5Z+Z1qkwjTKHHRLRMdMEuRF/E4OqW07AJWmCWi3jv6N1TJT3
         HBI+3/iu1XuQuOcRjfTIVDRLP6lKPYuuzGdQRAmD3zXSomywoPoXZNJoCArAnlDn5aIp
         Mp3WyHe9scfM70Qq3QzB/m+OPudfbbR13I8G3blI/ChaOXeb1E6Vk9d3f2rsZcO07TUe
         BXKK991hpfmQIsvTZg7oCoMoXpgcJ895cbYJAJuzxa7190PAnP4Y6BDPdLP8hFEbmfni
         xVog==
X-Forwarded-Encrypted: i=1; AL+hErGYUn8E9WXJi0j+omOZvaAlAWqhAPnnQ6PoK3QNkbjljz21sgxH7GWm4Al/cofs+LxFOXqYo1TPw5qydgY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Qo/MHNt08FBkPH+cHHKRKO4Hny3d+uVkWCKeTI6vzbiAz5GhR
	4e1OgK7B7YzUj/bxYjPOOn6xralktT+5JwE3dPyX0gJA0H3WQeYBnOEZ
X-Gm-Gg: AZFdTZdRAxfy4Jc2+VTPoVdxI88i0u36L8nj82upXSKQtS51+Rw3Sd1YmYKoktRuFzv
	nLlt/kYz+PoPWFCwdyRLe4g5IfDFvQ1CHn7YFFgTEos0BEz1ysSCzYEQeX91NsRvhNAcW1+Er4j
	CPNtnlZqSpcslUkN/YjW+RmnTbIJUBg7/foBwelKTxn6cQCgRfGE28sgI9ntYm17QIL3q5dL8Jx
	U/TDePQ/FQ787wRo+muV69GIDQEZoFLnMYJmZ1FT7UpJWehSoFx0jafe6SDr0b9Nk9Ercr4zXoi
	2UMSFmjeXqd2G253ugP82dhg4IQt2ujqYFVDLH/dgVvTqsNlUMdNEp0WXMQ1+nJPJZTB7aOCqnb
	6Y76GPVRo0UfKj7N7nFIDOLNNpok360yA3wcmrk3gZkT3P/B0fCF+pjU3KUwXPc+Kz/c61KVZ9f
	a25norxJaR+D24q+PLnua33u/o5mjsCV+vIDzaWzbX4FKLeHj97Nyq7tmz8Jfyurzk+R0Xqv2Lf
	6tlNUW1llSdorD14JrxE0BDu3WW2mvnnU57Pwdy94k/LnC0ols+2q2SgwelutuHBcJ7+iWGDOlQ
	8yYkl5vlnqCBFIL2F2sv9XFYgp3WgRQgMG5wGllI6N9cqa9Ff/onPQ==
X-Received: by 2002:a05:6000:18ad:b0:4cd:2310:d329 with SMTP id ffacd0b85a97d-4d1e909a56dmr216814f8f.11.1796332874078;
        Thu, 03 Dec 2026 13:21:14 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173e9514csm1365029f8f.43.2026.12.03.13.21.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 13:21:13 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: tsbogend@alpha.franken.de
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RESEND] MIPS: OCTEON: use the free memory below the kernel
Date: Thu,  3 Dec 2026 21:21:12 +0000
Message-ID: <20261203212112.42623-1-orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126085913.814434-1-orgads@gmail.com>
References: <20261126085913.814434-1-orgads@gmail.com>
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

Please do not apply this patch. sashiko's review found two cases it
breaks, which I did not test:

- After kexec, the old kernel frees all bootmem above 1MB, so the new
  kernel would claim the blocks that hold the boot descriptor and the
  FDT.
- With CONFIG_RELOCATABLE the relocated image is not reserved in
  bootmem, so the claim below _text can land inside it.

Consider it withdrawn. I will send a v2 if I get to cover both.

Orgad
