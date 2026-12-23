Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797990916;
	b=j4qSE/5DCPWY3DI0r056U2QySRxZ7e470l4pFIh/BOgmgfbwunfMP69peoJHq5b1IwNH
	 g8sEjUyMzzg/lyWHJf88Lzs98CqzU7moL8tfeu3/Ftz2KNakJRWOzqswPeHaiP8z9T90U
	 EDuCrACyiC/pJ3KF1ZSgxTRDsEUDUU1pUgHbujmZjS7gi36AUlsi3rxtfZm/cfQrz8TO4
	 xEriJCPf4g8LLkO26p5HK9h9PpViLLfxRE82ETWK7wElEqTzRTl4S+zp+Gx7ISQWjUN9Q
	 jow76FLR/jivhDQDPXbSxrqPXFdyc2GpSp82rSwmI1G71AdmC+aWshXrbfsXNADxtlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797990916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=1IPvFtSDq4XaeOcAh7YYmbFz+HObNQzu2X06XIVBIjQ=;
	b=i1N3dc30G6tfdLokm1/CU6Sz+OKj7f53RAB8mZNR6cacMqK2xwNqFAEghariCSYpf+Yu
	 MnF24dQjyIY5hL1oHxiXN4Nx0A4DAWeZlpw4jt2ONIw6PX6v3FdHD6bKs8Zlq1ZiikcEp
	 bqqU8X7vz+Sujn5wam8Z0wz0hBgwZYxJ+16og3Clg4pZt8gQ9eUO0UQdO8A7qzlWWMoEP
	 Zky1Ag/zeSG3aYw2rrqtHBCFZrZp42KdBJTFL+AchHg8DU+q69L0XhSHCCXcr+RKE2S54
	 04ooJG6IGGLHsXDUhmVOX4xTKM0PBXLz+Q7jx/2sQiKwO92cJtJhe8JQsuSKS8RDFQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=E5Hav4iB;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51B90606A336
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 01:55:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51B90606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=E5Hav4iB
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso1574878a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:55:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797990915; x=1798595715; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1IPvFtSDq4XaeOcAh7YYmbFz+HObNQzu2X06XIVBIjQ=;
        b=E5Hav4iBHcjyiPL1W0DvkxwyaETsc2v5vUJPn3l/pzxHY/7/SWHk3q6Dvoe+u58uA6
         OI737ELqVrrr5S+vMBI9f/u2TyWFIx4TG2QvVIZvcyijXACHoEqRxFTip3XseKRMGYUV
         ELEM2BpGDb5g0+SNXgp2+gjvpqAlSNong9Ztp1GqYPhTgiSyaurOXh/BFx1/RELKC6Tu
         mHLMhDsllqtlpXLQt0FskLDS0jO15q/9+LUu4mq6nUbEsmckd7ipLU5bp8qeD9eTsnq/
         tPXFhY2Rg2djImkrVoDys8EAT0iyF1pJgmsgvmFLk2KJdxLUBSwGk0eJ1pWo00Zk7SdJ
         lrOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797990915; x=1798595715;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1IPvFtSDq4XaeOcAh7YYmbFz+HObNQzu2X06XIVBIjQ=;
        b=s39Oe2XN4KLNRcU6X65FmmfjXiasUkpCTQ4RtjMqsVAeqS7JuqAo+9vR8nzA6QellP
         WjzP9xbqzlBMPp14yj7qs7z3u1sUyOx8UolJWdcef2CGduss9WtW9umhlRIqnrjy7d+k
         AlVVu5cvLYzUng2jd2CTnwnQMtesNcuhVCMLAkFtOvpaXomd2VUOxXuXkjcN2cNuzGy5
         JUUqDZSe4E9CA6u4bDnQobZIFK/llVTtkjXuKHFQRf0nspQONN+S605pzaKCT+1hUvKf
         MzkngK5WXUK8n925WbVupLoXWdILEX641BSHeFiTCJIp+IYIFNn07t3ZC8PXvRHhz6eC
         FqPA==
X-Forwarded-Encrypted: i=1; AL+hErFNcNjaAnJi/sDzh8JBj8nLeS3XD90k/Sl2Y0ofyUEycDsD94r43SNVrM8M1JaDzA4i1axZaBkkcuDar80=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZAKnVe3jN4X0I6ArbTWP/IMBDt2QfjoaExsTh8JoCGDo9J9it
	tZd2+3p5i0ro63O4zEicRKA41r7SFKaodICP9QJ4Vy7v2qKStgXtBLxnF4QA3zKR1A==
X-Gm-Gg: AZFdTZefMw6G3PY8erKF3TJ2dI4wB/brqqcLimXUKv3gn2nCIxjWbQQ37OnDCyvQl/Y
	+y2GgUgvDlgD176z0c+sEgX0SSg7Cbb6iXxO8ElP31BtmvWd/M0cZErT+qejKTymXd24h807oov
	aomc7uFwykMe8JXmWE4GOU7yWvIiTSZH2YG2Lk/cyS98QIZkMY7sQLD02T+v/JcOVScFy/ynzBn
	/a5EGZmXJjN7jo5p009vltrgaMp2GnUKT9iar68QeKNmgCzO6YLgaxSsNDwas+NvyQA6gYSUK+z
	FUXVWi14Ta4AuaYg6JPXswCmy2ioF0e5Db6bHzev/w/kkp4EV1gQz+D4ipyUyrW9SuW+gxltPdT
	fXrmse+/CdLxFYf3EdACkN8gGRK08gFqhTv3CgUkgHUrfYXutla19zO/+e17dV0YcFAKAH4/Yr0
	RFN0gVtlA3nkef/LPeiMZFXu99q0i3qaN6pJZQZmRJ5F8IRoowLW3OsVeTwmVtQ9Un6LfnPienV
	vLu6DvR+8VMTnpgDIJ7XqED77MX1RIahZmx2Gl4DIA72hBZ+8v9wxTgR8nkleMEnKOHO4IJY5qW
	uYlpR7RQU0lHXpPMuGnhxjD1PEM4C5VS/WhdKclUuyl9O/ax/Ts+GUVH0ZnQT5ZvdtttGGv23uM
	nl+npbfZgYqSaXb6gN/Xlti5U6+mfmmvQ9FniPHtcXusBClZWkvXVDYfcU6Ptk78NEWc9ctGa0l
	B17SWjpGLz/grX7z0GM3d4pkZRuKlrV8LvA/esDGLnnWeUpFjhi02Cr2YOG8j9X6WxK+IESXaNB
	6Ush6tZjrCmkyAYsrEAcriDsBQjdtGTt8E0/OZ93Crg3yiUYCVF6hgzrQsfMugDMWOowsgrAs6j
	fo8DrKPZJxoeK9ECbV9GThqnJS9Da3kPEcJbA+qgMgL9a5u9WVZsI70=
X-Received: by 2002:a05:6402:2422:b0:6c5:a534:9ed3 with SMTP id 4fb4d7f45d1cf-6d2ff301f01mr2544620a12.20.1797990914566;
        Tue, 22 Dec 2026 17:55:14 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d1b2e7dc0asm1712849a12.27.2026.12.22.17.55.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 17:55:13 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: andersson@kernel.org,
	mathieu.poirier@linaro.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	mr.nuke.me@gmail.com,
	linux-remoteproc@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] dt-bindings: remoteproc: qcom,ipq8074-wcss-pil: convert to DT schema
Date: Wed, 23 Dec 2026 02:55:11 +0100
Message-ID: <20261223015511.2732928-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223010715.2061076-1-julius@bairaktaris.de>
References: <20261223010715.2061076-1-julius@bairaktaris.de>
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

On Wed, 23 Dec 2026 02:07:15 +0100, Julius Bairaktaris wrote:
> +  reg:
> +    maxItems: 2

Please skip this version. Sashiko is right that it rejects valid QCS404
nodes: the driver uses "rmb" and wcss_aon_reset only on IPQ8074. v4
describes registers and resets per SoC, requires interrupts instead of
interrupts-extended, rejects cx-supply on IPQ8074, corrects the TCSR
description, puts the clocks before the interrupts and adds an example.

Julius
