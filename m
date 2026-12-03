Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796266708;
	b=MWIjkj6JF+tURhEEoyfAiWS7+RyQDMYQ+ATh5ncT3/JGBGndu0my0VJNetUa+VGiHq/t
	 o9JTHCsVPRsEmpkyfxpD20GzVwE5S6BMwgyyMr4SbbxCndSiz3kj+jeCcanaRuqNZqKPY
	 suPCXm/NKaXEDq4d8RyYs0HeqabWzrzLR66pPEWrdKE7NkWIXZ8ArWwa0zWr/2dJ4irLm
	 TqOw4+RY5g0LnXdJP2+rQXih5FaVmnBpDF4keQHqdZEZU72jB5VhQzbt6Ib7r2iBo17Dn
	 DOQT/7GtGKnCcu2KIklMzkP6ZfXlohpbGCD35rh+Q+vjyjZwu/dwlghri1bNAiVcPGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796266708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=36zdfimpzss5eR53etbmZf36AoY9MlMAiMFaUwcAGGg=;
	b=MQDDaun8TKa/n15k+iitGWJkemsfLefi3ECNNg6DcgTM4eOwEWEalJxDEhhWTdhwbCnz
	 hyXM9OLGDRdClk1aqo5PKg2XmduBaBVvtR6uL7jMfI9mW1zWu5fXgSEQWVtm3o5255Fph
	 vtNby+Tc4Oc/2NWrSKETe3j2Qqj0mDPKwGiBl4Wa1O4BcaNJeN+PB190KZkLuKY8pXfN7
	 y2rktQ2NO/QZjfGL1r8d5BO1ZPeLwQCFw0mzMFA0BiFpnzrAiJGQKI4zvMIgDBED5hLd/
	 E+2AIodMTlLOHv8bfWusQmEMn74m7cN3HeBcnu7w8ltka1SHQciLynTdr0qP6R554Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=wmYZKwov;
	arc=none smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FF9E606A337
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 02:58:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FF9E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=wmYZKwov
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-67921b515a7so14048863d50.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 18:58:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796266707; x=1796871507; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=36zdfimpzss5eR53etbmZf36AoY9MlMAiMFaUwcAGGg=;
        b=wmYZKwov8USl+59Dh2Q5z9EQkWG5kXrm1fOBypyLmj2EP38EJ3zBJHLvf1NLUotHRe
         LukENlC/oQgu24pmntk40q1kfiA774afClGeSfvAxT9YMUK+JYfyxrNf8TrP5T54n4kP
         F0z90qKwkDgOig944Q+f7PDiSRwm5okmXdLPU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796266707; x=1796871507;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=36zdfimpzss5eR53etbmZf36AoY9MlMAiMFaUwcAGGg=;
        b=DVCwsYL6pzK4rcqSqMNobH/oWJXE/1BYnF2utkrri6xhtTPkSUZuf0V03Tz+candH9
         aSvG3P6hKgW6vd6reeOEmGfYE5UH3+FwynA2WqKuGjXtsib06H0Xke+EYjOm4MCGXpsd
         SYa1mvS0OIfRE27JX7SuHc1m5srZtZUQwgQxRQGKxhazjRMVDAxxdKL58zfPBdIb6uSe
         VnWOc9XpDiABo2yVnrBVBSFtRQow91DGRZvNT3wT/4beZvheA4lA6pvi53/kc1uaDvX0
         2GuW9Lj+n3g/QwPiWis2d+Bcn3asxu3JZxzlsHA8NhSNcN7XMagP/UPUcg07UkfKO+7P
         L4bg==
X-Forwarded-Encrypted: i=1; AL+hErHxizj20y7KpO6g7UwAqvnp7KRfexz3saLC6PyCBj8Qqi0QXkBFPP8gOe+MgQ3vxVpfZCAqd/6pKn9PTxo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8iLCxuwNZ/CfQ82x59k93TNZewb8Ni9K0aeS8d6p4UsGtoEFXo
	dSec+ZoZufhJKfEUV5L1E3cz29IQsnuGK8uGsrj1t+MSPd/ybWW2shHtagqy3HLyQoE=
X-Gm-Gg: AZFdTZeVdvfAAFsn8nWKrpCVgHyMVuQUl9nNIk7Eu9N42lLqccxK5nn858CDoKm8PIm
	oPxd32h2X/sxFyZbVLkmrFKsI2xyymJIu54IuHhM2rrRMcbdyv3EeDwG4g+Itb+0nG0hlKmNy0v
	cpDypdxg1/M/uOZoMJrrem87b+i0RW42VCOW6dfDmDnp+R3WCcGkbNdGKee0J39Iabwrz2rpyNg
	dyonslwxqUIZdoojYmURDqBR7YUK4xAWrkgraXd+NlLQjsifcfybQnoa6fYcZjXdEexUL9g3kDg
	F1jUcx4TSznULAzcu5JFUjXBvbwViRltkh/hvXF5Mem354b/FBawzy94cudjQF0dieLl7rQqEDt
	/fawlATNOC4/rJhg7bO8WO2mrNDVbWsjmtFqboexzMPFruDx3MoAHkQhjEtCDPV2GAJ1uLqy5aX
	2ofHCXnm5qlEQEwtRu6ZJ31AqRHg6iJv0dHTlqrWFw7iJm3m8rPpAKGrwa1Ttjx1hQJx3nMlD0j
	Xi467nbimb+UT0Iinz/FsUDHd+2YQN6qnYBrIlJ9cpK5y4XqFAK5vnDI3WDNHw9uRbf5ch4RExg
	QTCWuwSCvWDuQ82fl6Q99OF78J0aQJu9GFvyLWG+8SOltKHgdmYjiImLkNwxK0Hgtg9aLY43V17
	MW3R5Ml81mgj02cXKnExAvPiUtqThx7XXHn+ljxccqNEKZZovY02NXZo4fnVk4KjQEOGHTMNntt
	DTUgOVSZVBpV/1eyjoy4V4j3ed0/fbJf82ITZXq3mPP2yKzVKZQ+doNM1NEJ/D3oOoKeEUDuDoG
	ZAxf8YjFnjHt56+kzoogaDEc+arskHlnKZPIAlCpLxe
X-Received: by 2002:a05:690e:4012:b0:67c:1907:5933 with SMTP id 956f58d0204a3-67df444f760mr21435712d50.75.1796266707437;
        Wed, 02 Dec 2026 18:58:27 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df3354fe3sm18920048d50.10.2026.12.02.18.58.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:58:26 -0800 (PST)
Date: Wed, 02 Dec 2026 18:58:23 -0800
From: Chris Down <chris@chrisdown.name>
To: Pratyush Yadav <pratyush@kernel.org>
Cc: rppt@kernel.org, pasha.tatashin@soleen.com, graf@amazon.com,
	kexec@lists.infradead.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: Re: [PATCH v2 2/2] kho: drop the handover if preserved memory can't
	be reserved
In-Reply-To: <2vxzfqwgue7z.fsf@kernel.org>
References: <cover.1796126791.git.chris@chrisdown.name>
	<58bd4ca045b33b71cec8509e893f4ff81e372dc7.1796126791.git.chris@chrisdown.name>
	<2vxzfqwgue7z.fsf@kernel.org>
Message-ID: <axDazymM1A9r6xZ3@chrisdown.name>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Pratyush,

Pratyush Yadav writes:
>Perhaps:
>
>    KHO reserves the preserved memory, but that happens later. Handover
>    failures can leave it unreserved.

That's clearer, I'll use it in v3. Thanks for the review!

Chris
