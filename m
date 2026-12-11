Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796964115;
	b=v5eAhFds+WE62qgv5lbImGm479p3LXczJrCwW0YFh1OgHs/UlEg5HiHa13ibc/+u+imB
	 HReec9ow2qRapjTuN2cyKwCPfvK4rAwHPNujuC0rFmigTDH1QfT875vg28Ydp5M7Eg7/g
	 cwCueelnZluSHTPxDwL8+ZBBXy4M/nIlMfjzzoinNYb8Ri+D4y7BzGzzoLWGw0BT8AKtj
	 DwdOk4pNjOItfsqaZc56ntgLjWtac3nhu6WP+CWZnGS4NFc7ZPV1riH6TGYdLtdK8g9kO
	 H+RydByLcuog6QvBK7U9ucgqGlj93KI23ra3d3MZCTsrmZiAQM1Fn0/mNbjg7YYwULg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796964115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=HaEvejjBOL1g4T17Q1XPGrNQ/XlfoghmozP1Hylmy2I=;
	b=TigbIddns8W/NPjhjNy0Gk+e1klzm4EE43M78RGRTZueAPa9aLVs29zWQkCgmJ+w1jB4
	 g0wj4QAc0c5vW3+44aUPvwa2DLmz7KTgCC5hdEVYE8v+YK3hDlMjnt3MOuiLIhW1PfWMd
	 co9fBymB/hiXatwSH7RLuJybJ9wzlUf1/kw3ZK32JiTQS/ks1QiHhQXC0DPyKPIYwSj4R
	 Qo6FNt++xZx88x2O6FPMPS2TJarPB+zvIj9B5hg0PddNWi1y4idv/tGcpQRocTnz0n31y
	 Dy1ADV1NiI1C64eBXoN1UQsCORwU6VgkQ3p+X2FDGruaNTMhTDF1ytR4eJBEzqS0F4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fCt+c4sJ;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D864A606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:41:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D864A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fCt+c4sJ
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f01f296937so4310395ad.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:41:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796964114; x=1797568914; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HaEvejjBOL1g4T17Q1XPGrNQ/XlfoghmozP1Hylmy2I=;
        b=fCt+c4sJFLWFy80MOr3FqJPkFqwRCxeviYoEvjext2uv4GeiDpzZ1tXUYLLGJmAn2/
         sJw+PZJK71m82QyzAzkb/OcLtQ3pInlb00eTd31ymYQrzBZH+86i3/mHA9siW5S0lYCP
         9vEZzRJX1mgJWNz14KpU2wsvrjfMZjrNuo4Lyu/HKblBOfwnSUEbMSef/cdwrCmlK4xQ
         LvnSptdXeM0MIPjWt/ddfuPVRD9kkddTp6dy3AVbZx+6fG1lB+ASWAVjriRdPZ/Lp58N
         HCirMNqnqi3QWEMtxh9THIpWZ/zgG/EdfoUV7UuX8FSaN2ixtEvTs4Wz1X+bcpof68R8
         Q4vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796964114; x=1797568914;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HaEvejjBOL1g4T17Q1XPGrNQ/XlfoghmozP1Hylmy2I=;
        b=hdvluzyCaXjQL/qraruHxy7AnqxHrG6P8v6hr9QXVatWXHvmazIVxlLo8P/Y7kCGsw
         +lj5ZDDfv+4dQFFMDlQw/j+iOi6VQjt9ZvzApqUANpQDvf8g176eogLnivG2rG529Xf1
         vBavk3blzIAfRo61k15L0flVCGTBKJPN6eDAWvdebuFbwYmQY9aw39ontddrSGQPdUNr
         zCSusy78y3PR38iIIUEQ5cz0ry09mgn6GvA5+DXS5W4kW7AjkmpRY70xSSc9YV2pWCVl
         2vjnazzsubOs9mS5oT5abRy8RwQCgqR4kjqkT+FyIWHnOeBMP9e6UJuF+GzDVhHEXuH4
         ttzA==
X-Gm-Message-State: AB4q+uHThG//tUH2gUHz+nF9viBh1Jd5M2uxbnuVRf0KQNl8hGem1562
	KGhDiUjM/VOVrynQ5YIN/Mjmnh0K3hrwELISXS7LJ0uahJ96pIt/x+KvVFaxaw==
X-Gm-Gg: AZFdTZeGmnnCOHVJ4pIWlquJgvGzEjCTik1jhJxtrXkXZCDr6GOZpb0qcBSYxMNb1hE
	293xwZUk71eAuTb110jajKMON1QbtHxd/c9ej2y+ONIF9lRxWtWsEVv9HaJ7pdxVGNNvUiMKKO/
	huQ+4uC0a6EuuEkv3aqaBSV63dCBX42lFJut6YCbzNivWE5m8fpTOjEZ+D12J3rvHNWwr7eE2WY
	bZ9UZKo+g8jsvM3VwMEhQSqlfS/Xmk2Fy3W+2z35oH3NbLoZuu6D0wkzv420jkGVbUcf1Y3axLt
	iblYRnTooXyFYY3xBNiOLlPOU6o3IZNy20woMSIOdIAgf92IEibF5QhwfXb/XxC2XAZEk5NHrKv
	DpS8NICVNeW4ktrKFagEWNWNSVAzJ96wsSVxsXKwG5Q2Zmw65rzL7bLLZLPIgxoq51EEb7Xm1gb
	ZUpq/vbcPZaZTeXdwmAyvUirpRUWnJ06d5+NVoqpAsGjmXiQwOIg8mx8CbTWZXH0kTENyBpDlcg
	usWO9Xodqp3vd8xUaS3lfoSiRmRF4uAuyTsn2/ep93BlxEGPQH2uRvm0t1+upI0rZSUwU4p0NnC
	U5b8fYGUQUpN3pwe4i9Maie2BaJjBSUZM8s6h0yL
X-Received: by 2002:a17:903:fa3:b0:2ef:f37c:723 with SMTP id d9443c01a7336-2f47b8f115amr15828665ad.9.1796964114220;
        Thu, 10 Dec 2026 20:41:54 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990914sm6889895ad.27.2026.12.10.20.41.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:41:53 -0800 (PST)
From: Alex Guo <alexguo1023@gmail.com>
To: netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH iwl-net] i40e: use 5000baseT in the 5G entry of i40e_speed_lut
Date: Fri, 11 Dec 2026 04:41:50 +0000
Message-ID: <179696411016.2227244.2956736642707435260@gmail.com>
In-Reply-To: <179682517631.1752025.8370989447810280025@gmail.com>
References: <179682517631.1752025.8370989447810280025@gmail.com>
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

Hi,

(Resending to the lists as plain text; my earlier reply was rejected
by the lists for containing HTML. Sorry for the noise.)

Some missing information for reviewers:

- How it was found: by an LLM-based static analysis tool that starts
  from existing bug fixes and looks for other code with a similar bug
  pattern. The report was then confirmed by reading the code: the
  SPEED_5000 row of i40e_speed_lut in i40e_speed_to_link_speed() tests
  the 2500baseT_Full bit, while the rest of i40e_ethtool.c uses
  5000baseT_Full for the 5G link modes.

- Whether it was triggered: no, it has not been reproduced at runtime.
  The report is based on code inspection only.

- Testing: compile-tested only (x86_64 allmodconfig). It was not tested
  on real hardware.

Thanks,
Alex
