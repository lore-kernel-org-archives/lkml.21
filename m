Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797121270;
	b=hncf36xqGjDEo/asa8LrH0w4gSfocC5Kq+ho1DxgyJWHzWyFh9xPVDE2RKvyP14IjRJ3
	 9CB3aJu/kOqM4IAxyMR4paNuKCjs1K6HXrH9bNVZGjYW7ms2553Q53UuFe0ANITKjPs3y
	 owr/feIW71TnnZIIt9WTd79M8n1iFeoDQ19t6Kt+3JkxVcX8MVDNJvqBd8Avbn4XyC/LM
	 eVqKDvC+dHh/yvKxuzPh+mOxTo1IpJmrb8cKBkKGJX4rS6s/b1jXgXoMinYJoUxsGQQZQ
	 ZUj6qWayk8AtzUpNwWHmaFG1+3WnzvwqdLYnez3UXe/FUmhTBnYvCSUFHWfIwSRaDJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797121270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Z3ywSfQvtO8K3cm9D1RM5pxEwPmG/c8YhcnhagH5NBg=;
	b=K4R+qVeYkvLu1BtAS+ESciZUxncNU/jatab0q8eWa6lkW0S9r2xqaUA21ed2ZKxrc4CM
	 bv0Np8eZnHsO6vibs7ITY0PoslsUs/fVCMxcKj9jwXDVojRX6E9bTCkFGO6dK5RLcM3pM
	 MKMJDscpVTrOXGgjA61lOBNt2lCaLNdJLCbomSjXjANgLJICBMppn9UkXI9+bNlEm/fD4
	 CEIcO2ju19ujUa5Cqyik6PcNKOIxFfIxB422xEgL6PrtKTI6ZSvKxvshdGDMjQ+QaEsFt
	 fr30/2s3d65SDG/jOl/QeZOnAikqWEs/D97v3+DZBP77Jww7fSirI8i3Qya36jpXhNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SpNdVuZP;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD8FF606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 00:21:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD8FF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SpNdVuZP
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1357973f8f.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 16:21:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797121268; x=1797726068; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z3ywSfQvtO8K3cm9D1RM5pxEwPmG/c8YhcnhagH5NBg=;
        b=SpNdVuZPxYLoUkkmCY5RvereNQVHurS2hK8l2zGZCCJRlYOKsuA7AHaKyymCMVxdit
         CK1MvMXZmLtldO2AH/YoTp2V/2imGiC5ywL5eNUGVpU5HHARj5hlRWUjkV1DqtfhxNey
         eyg9c6Ph2y6dOMHe/+6xnm82lp3qKdaGKQvchpr/QkEFYfxkO+YapcmStqLCIYQI2ACA
         HYyuvp5PjlWx72GBOz22CKU5B6LZUIAYNzGYN5daamRyZVlKeZBhK0YEgYkZcOlGiBsR
         QKtJcoXqh7XPuDoL8+2JJLGbaJEhUWqrmI6EA7b9xQy9K1hSGAAXl8b9B9l/TAn10h/0
         5fsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797121268; x=1797726068;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z3ywSfQvtO8K3cm9D1RM5pxEwPmG/c8YhcnhagH5NBg=;
        b=B7edkZtXTQqHoOZOolq+ZZ16uGix4nHyop5+XxxADn49NxAlve4Z9KIhUKSUiaXYvn
         DeVi8tYIFatZYUYclNWEJbZ06mBOG3b7RoEAoCuqjoErH6CeNRlC8QCZ7Qc7mS3mjEnO
         TeA9wzNEJZYa34EgMiGYA/hhQMRDvG0amL/iA/hy4OrjxH1XjGorQzrYPEp3+SDPOw3I
         nuiAMWxyF3HCXDO2n61YvcCyEe+pjbLFWf0Kjke+6XseRXP13vWOfhsRIYnGcvqHBr2p
         JJopsAHr7FOw8LyXNMmCfiWCG1hpO7eXyWo3fmYL4vOQvJiDkqL2AD4XJnv/nvdKgnMV
         TRJw==
X-Forwarded-Encrypted: i=1; AL+hErEcxl8Li1kkOq/5JFY09kIEXs0BNLZwkh/5ficMlOjz2FF5pr/KgespfcJGoeDsOikCaNfUwgtBnD9akwc=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+fGYZE5cDR4H5mvsWeSweTFzxozW1bULPDCqVcFiraGcKBKWf
	SVaTob5bchnnOY0uRubrU4WHE6aqAqiAXxxS4IMu6/+moqQPG7FS12gW2dkEH8uCHiY=
X-Gm-Gg: AZFdTZca+UwggtaetXzZ7mmjbpObglWVYO/2OM14H/opwof7sWOdyt66XLzuYRk3lIP
	NKLVohZFryl8VtrnQUZ+eAixYfXsct2RgEMneRWoIbCeBjG/EUHMVDbYYZUBG7f2TWsAzGPlO1e
	WCAqoteiUPYYRpQlAliYhsZC7O417nbO5QKU59FaMt4YCjEipUcMR9shUXyUtvCABsUv7yBEtBV
	vZIDlntu/FSxS5xGMC0U8Lv8ffCXOThmGs+K/jfkvmleDPBLR4+8bRoWm/1dpjMbfFp42cX/px6
	U1qjdgfzF/t7fG7ejYNOYghhFRPlrmeJHtxRf80NgZ3UJASbVTifK0U4QcwVRfkZzxnPLtl2Btd
	bvJ3sODQfk8+1I+qmbgntCk4gUFQd1zSqzB54/kFsAgVCKUe5GL6JeyY6j5qDWK/FMWqo820D45
	CCo78eqr5UBz0ziVnud25nBbs6qgWvdYgp7TPvNhqzmubaU5CqLPP+2TvPrHcQeWrsPUqtrwhZX
	HKGENYtMptOJYFYzHbxo9BMBkTTIi8IHF1CPSO2f79NLHnAkjVNGKEmQYzGeRwfVVthKcAsbn7t
	dPLQeL3fBFUpGJqVwfhF7oW+6e4iyre+VKz5HL+AX6xg6Fo2BjOguhIJ8tnS0WI=
X-Received: by 2002:a05:6000:2389:b0:4b7:760c:71ac with SMTP id ffacd0b85a97d-4e55ad9a073mr3845400f8f.24.1797121267770;
        Sat, 12 Dec 2026 16:21:07 -0800 (PST)
Received: from [192.168.0.167] ([93.107.73.184])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d97cfsm572026f8f.27.2026.12.12.16.21.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 16:21:07 -0800 (PST)
Message-ID: <466d2ddc-2526-49ba-acc4-d60ba37f6062@linaro.org>
Date: Sun, 13 Dec 2026 00:21:03 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] media: qcom: camss: Use contiguous DMA buffers
To: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
Cc: David Heidelberg <david@ixit.cz>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Todor Tomov
 <todor.too@gmail.com>, Hans Verkuil <hverkuil@kernel.org>,
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, Allan Siriani <allan@fatecpompeia.edu.br>,
 phone-devel <phone-devel@vger.kernel.org>
References: <20261105-camss-fix-dma-v1-1-74e9ec56e518@oss.qualcomm.com>
 <03d17da3-a7b3-4945-b5b6-fe7f65f6187c@ixit.cz>
 <202f1240-87e7-4f6d-b594-172248c2eebf@linaro.org>
 <20261213010653.78eb7817@foz.lan>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261213010653.78eb7817@foz.lan>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 13/12/2026 00:06, Mauro Carvalho Chehab wrote:
> Hi Bryan,
> 
> On Sat, 12 Dec 2026 23:02:19 +0000
> Bryan O'Donoghue <bryan.odonoghue@linaro.org> wrote:
> 
>> On 12/12/2026 16:41, David Heidelberg wrote:
>>> I'm afraid this commit made a slideshow from imx519 and imx363
> 
>>> (downstream code, thou still, not shiny ccs driver yet 🙂 ).
> There's something broken you your e-mailer.
> 
> See, the above line was actually:
> 
> 	> > (downstream code, thou still, not shiny ccs driver yet :) ).
> 
> But you ended replacing :) by something that causes Patchwork to reject
> your message:
I clicked "Terminate" on a prompt when composing a reply wasn't 
intentional to send an email yet.

I wonder if this response is mangled ? I assume not.

---
bod
