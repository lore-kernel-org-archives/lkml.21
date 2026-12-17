Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536729;
	b=Z9nCyXAV5sFFFTZBsTp0A/Ilod8UTeEUzS2t4GQg7MjZJAH/RsLYWaK+9F4ycEFu/zPZ
	 /K6sSMVGqmIuOoP8RKLguNSY5U7tdF5TRfi5HZpTdVqVpNyhHRdqo1y3nsDdnXtSJ34Al
	 uzYJP6YewRacszIxdcXW+fB7TLZB6QKPTVTZbEHk+uVkzZyvVpher340bJCqglQQb+T/Y
	 6DlRUD6Kpa4AXcsSx76GPK3iLZOXEHI7ZKlTtZ05HxMGDhn6mZ8vVjePoyI15zLIuV/ce
	 Gi0qnvzsmjufQLJcCw44ZmncOb6tuaPHaDXkMj4BPkHli9M+FHY9HdsRqsPNAdshfng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=TIC5m7u1QBDfFKD+T5b8uTwDBUDu6DtGIaqBJgWsNV8=;
	b=g0HthXmimzThAgAI4GcbqYPWoodRqtyd090HvzyzOxa23/MSfYGzYgE7gBzr5YGhw/ag
	 pveJiFK9yZE6QfyoDLWav22NMM1IGazv/HAtnzPxldXa9wT1Umi3kxjmxGvTFQkv1HmhB
	 i8jM3Zes6fAfrnG1EYHNPRmSoPunZ7iiUNTHGLfQaEL6SRyrKIsSQ2Z8H1NxFr07WPlS7
	 wpu6hA/BJ3NmqxjRxdwWzG5DNrvqabI8rDN7lD4pB+P32xFSv8aGaX4tVoGdqd4lwjQHf
	 bXtYuSFeX2TRqq1u/2IV9oYRYmrnftB+uWhTnYn/fwS2RjREaqy+YgG6jP29HV1FCpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NP6Xj6AC;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CFF2606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:45:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CFF2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NP6Xj6AC
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-89d6bd67045so551531b3a.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:45:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797536728; x=1798141528; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TIC5m7u1QBDfFKD+T5b8uTwDBUDu6DtGIaqBJgWsNV8=;
        b=NP6Xj6ACbfpDJzKBv40qRPjSIyXRu4rNWAkgpnEmfWgUywk6/+ljWP0u1A7d1xLUjm
         RvfBRJMvTkfeA/EEaBnXTuTG+/z2OApMAyZ63m10bvQlhNn1V6VXiU4oLmzInMRW7P92
         4nL6xG2o3jx758AsQt8c+MZ/hOvQY0eKkHQ6hIAQX7tF79WPYLtlJiJ5TaapG5CGV8U+
         bexgoJAOSc5z1jrQndMelEEentv3EimVn5mHpcvPbcOvekvORSaaWomQpWYwj4j9ydIJ
         Ivargdgse06Io3x9calq80t7BotJMGWFH1se+mk5iTDipcJ9z2cPYV1L5z07yO6hKUWS
         iInw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536728; x=1798141528;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TIC5m7u1QBDfFKD+T5b8uTwDBUDu6DtGIaqBJgWsNV8=;
        b=HzU++P2PTz807+t7jN+LtPc53eqsX6yuat6a7TYhcwMaKWm/+Yz2lb9OJrCNBDogOs
         dXPOvd69/1sYEWpqiyF739vx9vFdvNPyWQ/xa6I5byImu+fcssej1mBXzTnMecx0Sqh/
         Z7KUbfrZYawmHVTTC6F3Lu6gPOPLfqXkF4/g3LR4Z7sU83iDPQN2IbDy6g6aXyevJgZ0
         9S1eTaPzU6PmfXJvu+XUGnptOmluSFp3HGKsjKZdk0Q1aIctnm/tyTSSQgK8oW9HCnfI
         oYXcZ/ABddaJ5BY/pnPeXR0WJtb1nFGWM+LOOf15z81raShvY+ffVm8uUKvZhf1qiaHe
         yHsQ==
X-Forwarded-Encrypted: i=1; AL+hErHGn75TnzPDqfo0RHNZyl/ubzzLyh20oadq1iwv6NuvOnBprg5xSBbqzU7LQyWXhx56YRXp1mtt0FK+s3s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGb8VLCHbhkNNT3qvEmrAa/IOrn0mkRXtteazPI9C7EEXd7b3w8
	npaKklBqtI7uF0v/hOFfJX8hDK/kfxvHMoiNfcQmcX+2xAeOMCuiPr6c
X-Gm-Gg: AZFdTZcH8PxT1ZUahCWLo5Bv/nLYNHfsVaYmMs/hAg2+7dpixiWRHzznBXh+7fixmbb
	ktGvif3KXDh0b3qp3fltAVYDUGuIA1IMRy0xdxivU6nSTKGLpEnXbI+4ISHk7lBj/ck+HvpAfVK
	W1uYmFZiJjdVUQhfszugYvWl5D9LqwvDOgoWLEtflxhPbbC3278A4LEpB6gWNaErxTcD6YHLtR6
	G9y5fMWhPFh2aO4QR5MeDH421sJkNTZey8tmHMFmX80FPzQmFbe8wiecNu/RvcPIaC3HS6rUKY5
	1myB6m4Wz0Lqq9fsyoY5opQprU3Q/G9LO4dF9ZSLUzxCpSJd/2R7kgqg1YGKuwzweTkZ5YGvsdT
	yRdpR6vggGIo08MdVJ6nbyn0SXAz/xmeNF+IqGggPTiY1jag6D4achNYtP9e3dRItqLNvlHAzna
	bKIWRX/szkxaoY8lOYCXVodrw5Uti6pit8busXyzKLoDHjEhDi+ksAM6ytuCurAmimNmmwWAopf
	rhQbcUmptaGFUzqqwYiAnWKrGcrJfjsbqQAq3pj7IXL6+LxvhSEByFv/wQQ79IrJ8kY0MHmMRoQ
	O/C4zCPpl4IGxQXHFbaLI+U/C+gxsQ9iVnIvWG9kGsEyvwT/ptcx2N49TMuXmsxCfBv4K2g+GF4
	kiw==
X-Received: by 2002:a05:6a00:6c9e:b0:8b7:6ffa:f201 with SMTP id d2e1a72fcca58-8f1888e8842mr2965011b3a.29.1797536728005;
        Thu, 17 Dec 2026 11:45:28 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f1d20c3750sm3219336b3a.27.2026.12.17.11.45.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:45:27 -0800 (PST)
Message-ID: <85a02a75-58c5-4d8b-8270-d0bdbbe6948a@gmail.com>
Date: Thu, 17 Dec 2026 11:45:25 -0800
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
From: Florian Fainelli <f.fainelli@gmail.com>
Subject: Re: [PATCH 6.12 000/747] 6.12.123-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261216145305.510565757@linuxfoundation.org>
Content-Language: en-US, fr-FR
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 06:41, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.12.123 release.
> There are 747 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Fri, 18 Dec 2026 14:51:45 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.12.123-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.12.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h

On ARCH_BRCMSTB using 32-bit and 64-bit ARM kernels, build tested on 
BMIPS_GENERIC:

Tested-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian
