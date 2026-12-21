Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831555;
	b=umCwNOXx8tw9/ihZFtXV3qUcN8UgVC42EpY4bO8ADbXoftCED/eF95kdLL7chvYeIxbk
	 XHJibXT6Q8dg8Hld5ywAQrHFJCEo5RBFiOkO0mU1eMEgFrsqGTHOZ5+4nNoS15IVR62UK
	 pVK5BslqfivxtvvWi4JAGWwmFuxhb4i1XSbvgxtaXBam/+Q/wQIk9YQwGyEUMwFZtuydz
	 Dwv6tuttqPDMLDLJj0eeE+pQ6ty41X+jZ8usBuLFJ9smBEvwoXFSfBH6e4OF5tK5n95dD
	 ZLkEwPrJ9O6W8dGC0Uu3ZnUI83CmyZjKHfJFRTUHhVGwQBeuJ0AXtTIMcy34AaXfCUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=DF9+zCpnBEw3nvQvBnIuZkLfuK0XovKT18DKYMBlcmo=;
	b=jwZnA9aisd6poKcv5hUGVUNFfvtN50l+X1X9UP0lm67xFihm9PPSyLk3dcVqqY4MEzD/
	 MKZgJKJAVTsEUlNgowt3ATuJOjW3Dg0tKaAMy83ZSMUs4LaY11Ct8shYiVzq9RrhNVwEL
	 hI0H7vEJb2kHVOwLvGvIMtS/FxuTjE2QvdFmONI80VcE96U3eBBA7+xkO9Dc3GMwo2egu
	 Q3mYLt90G15cvL7S9eVMP2Q1rpFv47a92a+EKgNftH8dewJimh/DBVz1R8jypai+x1eEY
	 WGpJ8I2COXDDoc0ALnfJlCoQfGGlHK2Ogssj+VGd8JPep5Xe6+/OFvyIQczl5FuHQ5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JWlMcRwm;
	arc=none smtp.remote-ip=74.125.231.137
Received: from mail-oo2-f9.google.com (mail-oo2-f9.google.com [74.125.231.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B8FF606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:39:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B8FF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JWlMcRwm
Received: by mail-oo2-f9.google.com with SMTP id 006d021491bc7-71ac6998ce9so82701eaf.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 21:39:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797831554; x=1798436354; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DF9+zCpnBEw3nvQvBnIuZkLfuK0XovKT18DKYMBlcmo=;
        b=JWlMcRwmQCMU2SP7zuzPXsY2ZcVR947RzXqXUONau6nrcuyLOG6BIrlhY+QYjTemRG
         +bZ0g7JHFudh6AwLjwhtv/5duWBzraZ3/S2wVvFaJmGf0r6iWtc00FVucBC/Mp1WM9id
         hx2cPw+Dan/XMSZebpD+m6oXhun0BkM6NL2fv+0Ngq7CgaGuoGTFZJGiwdLs5grA5mnd
         +VRugHKu1hI9WGrLa6/VyySg3XgKwKB02TWCEa+LJ8eJ8vbqJsVYylL53e5GrXPD7Skm
         vfZR21zWYPPZ4O+jmHa13z0ehFS/oU3NXTgINRqAOY439ztqYWUlsUaGACPTI2Hytyyo
         qoxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797831554; x=1798436354;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DF9+zCpnBEw3nvQvBnIuZkLfuK0XovKT18DKYMBlcmo=;
        b=R3L4dLusw3RrQVZ59yfMYAVputncPbPXMykCEgdEPCvzxXsq0DktmztYV68kYGVFxZ
         Y00Htqon7D3B0zg5PkqKDlhIDScMSBm7uCznqrl9OMYvM1RaIgHTUEZ5ZuTQbFqZNMGS
         Wg0e9SluYEI4UynefkSvjtMeWYi8LpLWFwz/hYHlf6Ugsmvt9LfvmhSLxFDJpDc+DgdQ
         G91vKlK50Mdv8e/9+t5cNxcck3ILNXh77BwMl7jbY3eg8l6HLWm82ngTtEiV96DMNF08
         seNEPP/Es6w1DBk3+CY9CoTDMWlRQGDdyo5uT4TxjEwkOGIs801d61aw3LFBckz2xRTT
         nsxA==
X-Forwarded-Encrypted: i=1; AL+hErEFRFjx9ckls7zQTRUajbjR2/n0PnDDX2s1v6KlK2P3UsYWDL+FPn0uWwlydPe7UVwCN3zNfN6ZNLpvU8o=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9LHMPsV8H2UiB/5xQl8Aia8vR5dCz4OIZEApI0xgFt83PzHXc
	QdroOFFzpCKTjrKycm7LD7K9GVGdPuZ40HTP2uTgh5yJ03jDWY4dEPYd
X-Gm-Gg: AZFdTZfHrFAJMJQbH8whpDeyJlRzre0VZaZQwikDoFS3XS+OP+1rUr+w2eqL096ET1B
	SxByY1/ThhUiCE1/MuS2ZyYER8lctVjH7vB8rTXJbaG8zM04LP8wfn5Pkjo086Z0o/jaFlxZ5he
	V+hi0ogr3rml1rlFjdROkOmQ2u/Kt1rl88oRxi6ATDPCibHLqGkg75ORnI6eHkXn/X5umliR+W+
	LLxY7/Ft4J3UYkpzHg3Wam+/OIDmQ6DP3k2QtnuqE20lvcw49Dycj1fVsBzHVcJEz5mHSHaDOvZ
	LGSsKlaHuVDpGgqlegAj2B8rxJq4uy+X8eanKRta+pt2yjtKfp30m2IXADHU6v2ZEPT6vYOBYY0
	vsW/Q4n9LDz8dV1qJjBsvHyxRlU+NPf60z3lZ2ly2V6bGlDnjwMtFqpX84UXC3BC2F46dmZDe5u
	suuQD1JG2yOQrlNVqSypREGodDqpCPgzxmBGbmUaTHeMAdJGR8DC5hHFXEnqfU2/Baq3C+CLHg1
	bKu7H5TpvptsW7KSkaTfXeMHfTj2nNKBXXdEH+QX8dfKhf+kzzTgWErzQvqNwlQH46DH/5WAkYp
	DMqqxVB+VcxpfOhSSgUrwLWzJ7sgD8/oeL8sV4tA5/+ofVOlYWPmd2jllyndgA5Sssy7596E2/i
	azmI=
X-Received: by 2002:a05:6820:81ce:b0:715:21d1:b87 with SMTP id 006d021491bc7-72eb458058dmr3480930eaf.0.1797831554445;
        Sun, 20 Dec 2026 21:39:14 -0800 (PST)
Received: from [192.168.0.118] ([50.26.120.197])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm2263833eaf.8.2026.12.20.21.39.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 21:39:13 -0800 (PST)
Message-ID: <6e4fede9-c1a3-4159-83e7-9af130457e29@gmail.com>
Date: Sun, 20 Dec 2026 23:39:10 -0600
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
Subject: Re: [PATCH v2] PCI/PME: Clear stale Root Port PME on runtime resume
To: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
 Bjorn Helgaas <bhelgaas@google.com>, "Rafael J. Wysocki"
 <rafael@kernel.org>, Priyank Rathod <rathodpriyank@google.com>
Cc: Lukas Wunner <lukas@wunner.de>, Mika Westerberg <westeri@kernel.org>,
 Lyude Paul <lyude.paul@maintainer.cc>,
 "Derek J. Clark" <derekjohn.clark@gmail.com>,
 Mark Pearson <mpearson-lenovo@squebb.ca>, Timur Tabi <ttabi@nvidia.com>,
 John Hubbard <jhubbard@nvidia.com>, linux-pci@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-acpi@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, stable@vger.kernel.org
References: <20261217-clear-root-pme-d3cold-v2-1-0180141b1de2@gmail.com>
 <c5817930-2cad-450a-a7dc-48889b9f5eb9@gmail.com>
 <35fcb7ae-a480-4f6e-af10-d6a0838f9df4@oss.qualcomm.com>
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <35fcb7ae-a480-4f6e-af10-d6a0838f9df4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Krishna,

On 12/20/26 9:29 PM, Krishna Chaitanya Chundru wrote:
> what is stopping us to clear root status with the help of quirk


Nothing -- that's what the quirk does. It clears Root Status from a 
DECLARE_PCI_FIXUP_RESUME for [1022:14ed]. pme_poll only came up because 
it was asked whether pme_poll would already clear it, and it doesn't. 
Since this only happens on this Root Port, I can send v3 as the quirk. 
Thanks for bearing with me :)

Best Regards,
Ryan Brue

