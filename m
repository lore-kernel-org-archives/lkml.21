Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537473;
	b=trsJ1ZuDALsQ9ZVw08FkiF0swlaoHQOA2rzKag2wOMINV7juALZtjrvN/3izaQ0yeNNs
	 LpcSsjkGC5513VTPJKa2ctP9+RxFRcyPC7fqTSCEJfqrBtYa33aKanJcz0os7rZMEB74p
	 DyLlnxipdr/YOj2dRs5wxF5w3x1Xt6j3mZKWsAVqngpIvU8BKOdE/NvVleOiAFRmrO/fX
	 HAEXh5f3nQuB8l3mKvdHAsxrOcuBWsTLTrx0f3+2tFVGPzZco93qVPkyKWaYt0VVYdeJ4
	 kzFmpcmuv5zODMw4Oiu8e33UXcYEIU+5rrxakBt3LfdrHQaIayUDEmtknvvgk8dbJtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1n4FTMExyvnfb0o3l679uGXg5+Rv7zs5mVpf48T+4E8=;
	b=ktCSfGr+HwlJSOVuEz77XUL8KeNbZcpgt5HNmGjg6LnjalTDDM9XTITfN795uspneti3
	 nvVtOj+niS7soXkfzFpeTlRTSRPV4E3sIqCS0o83xKaz13nYfRXHCfmdoblZnu7AbOBx6
	 E61pa4KutYxwSE5l4owPtGQZRs8qI0xHrut2qjMTRhyPjNUl16O+orkCC4cmDFa4ch2mL
	 9K4R04VIsfadluayaTXupPWF6XXbvJiAAI37dPqmpNRBlvG41PKIke+YkBsnsuOLM6R44
	 xzkf7O9vFj+PuhSsjT2hcJYtEgO09KzYnnNLMdy4gV+EXoxJvCtWq0SPhm3EZ8tvFNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vQcg26Tn;
	arc=none smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20773606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:57:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20773606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vQcg26Tn
Received: by mail-oo2-f10.google.com with SMTP id 46e09a7af769-8654beabcaaso400253a34.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:57:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797537472; x=1798142272; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1n4FTMExyvnfb0o3l679uGXg5+Rv7zs5mVpf48T+4E8=;
        b=vQcg26Tn5r93AzolL5glO6xa2zr4kynr/GGwltj4f07tRjMqwdqm/SiLEmxCmTtnuq
         QTwl3m7SZ5f1leTzAP0s3m81XnQ9XPdh3vQY2j3borR04wAytC3IZe3pZP2hf8OzycC9
         MPNfpCYmG2CPf8t2me7HXRIAckIeVd2vDiaVzE0xcQN5mmBoVHK3Ybb0EFJw2weaphZe
         eSve/uWObyWh2oB8VYfR2scCYdjmoqgaAHCUqUmr6ptUU7RFGd1hwW+mEml17RPgPeC4
         pvDQAbytwawd0syS+cRBVEz+i0avQ5KEUOwOHh71TY2YkW/8tId8v/nhCPuEgKlogaiR
         h0zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797537472; x=1798142272;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1n4FTMExyvnfb0o3l679uGXg5+Rv7zs5mVpf48T+4E8=;
        b=s0B+9RY/nfN49GcPZ5w+A3f2lYkS91RKaZkuhyJPWrBIbBZnaw2US4kjmlWVsQTbGE
         X2IKpk6ALMQehYNYBQfFp28DFuGTCnAHhCkkapiuWRZPMYdF3lUxQJtdNpFC3HdznpGa
         YRw1jvHM4a+/wyxW+eIj1z68CfIGxu1IA9dhfcn9tv3lPbOEvv4UGnb61xAOgYtYtvYk
         QWFCtNTmAIQIgzFk7GkSMziWefMAhrEhxsPBmdNDeGS7r3y1IVgfA7Doe6xAEB+44IDF
         2HRmsXiH0SuWx7c46qqRJ70VzP7kIusieW1Oq3yBu8GnZtVNNWcNRHhj+KxaQBORfo1a
         hw6g==
X-Forwarded-Encrypted: i=1; AL+hErFn135fzwXtU5fetymNI6xSei8fsZXvd12v8lI9g34qIy83UE1x88X5QW5OXMAS+7ltsO08wlrxNCZUrN4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8CHB0qOpakRmr/wDA5ydFF6SazE9Ln367UIAHLImjbonBDBKb
	6fSEXSkBVo5hVrhyYHm9JRn+VcdLzG5rQYrpBmGldc2YuVeomjlPkuNX
X-Gm-Gg: AZFdTZfL0R6ZdzR2pmCtQX4H2iQIQql3IHoXNzOWkvuC17oltkXHPMT6dnU3cprxeQP
	eE4mVz9Khc1c1OiSlgmgeovpHT0cAwFKeZN8oDqgY5eYcH5RLP7nTPAJDo1UpNtjhHYGB7OHlTL
	h/qoJ0upM2q9LCgdKD5zqLeg7FVcNljBF3BSaE51yA9aGA2chHHORpPNSQPnhbuijS0XSzNlrtQ
	eFZlC/8iyV5TKjucXlxFoh+Dge2givnPBEgdda7qGmA1Y/4swMT8lRZ7Q6MgyrundDzlId9GvjD
	xOXRhC1SFvTOeQdoCEvjbgDhnVfsNOSkn0fRsVerhWVjthVbtXQRU3uKY0IgKxk05e8e/Is/sK4
	VNc9e/IPKTo3RdzdpFc25FYCobOPi+Xx/bTA1ejjHeXu6Nj02SqqG4tsQTDLWD+DERxEhYlmhNd
	fhMVQuj8wXxmmcHSnA4Kl6kgmIDzp100TCRjUov3mKEIBs6oN4fuFRkhN3YzdxdS337aJ35Awna
	XoFe8+qmey9r2fZvPqXIs3mkGFNVlpcHGlDaUi9ukgBWWFIIppylsCwI3zKW8ywiYYU7lTowqOe
	QuvcX/ha8y7Fc6B+W6Dcn42rmJzg94KLNkQCOJB223oNxRNYcW3sUSawPazUjIHTJMQ=
X-Received: by 2002:a05:6830:4127:b0:866:fc1:58ae with SMTP id 46e09a7af769-866304aa5dfmr2407678a34.12.1797537472066;
        Thu, 17 Dec 2026 11:57:52 -0800 (PST)
Received: from ?IPV6:2600:8804:5716:d800::591a? ([2600:8804:5716:d800::591a])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d896esm9555012a34.1.2026.12.17.11.57.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:57:51 -0800 (PST)
Message-ID: <b7f82a7b-d37a-476a-a822-e520f4aff31c@gmail.com>
Date: Thu, 17 Dec 2026 13:57:49 -0600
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
Subject: Re: [PATCH] PCI/PME: Handle PMEs without an interrupt on runtime
 resume
To: Priyank Rathod <rathodpriyank@google.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, "Rafael J. Wysocki"
 <rafael@kernel.org>, Lukas Wunner <lukas@wunner.de>,
 Mika Westerberg <westeri@kernel.org>, Lyude Paul <lyude.paul@maintainer.cc>,
 "Derek J. Clark" <derekjohn.clark@gmail.com>,
 Mark Pearson <mpearson-lenovo@squebb.ca>, Timur Tabi <ttabi@nvidia.com>,
 John Hubbard <jhubbard@nvidia.com>, linux-pci@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-acpi@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, stable@vger.kernel.org
References: <20261217-clear-root-pme-d3cold-v1-1-c3f824b84340@gmail.com>
 <sashiko-outbox-274606@kernel.org>
 <151ac8f7-523f-420a-a952-275258fdb9db@gmail.com>
 <20261217180611.1137866-1-rathodpriyank@google.com>
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <20261217180611.1137866-1-rathodpriyank@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Priyank, thanks for looking.

On 12/17/26 12:06 PM, Priyank Rathod wrote:
> Instead of scheduling data->work and downgrading the spurious-interrupt
> pci_info() globally, clearing PCI_EXP_RTSTA_PME synchronously in
> pcie_pme_runtime_resume() under data->lock (with spin_lock_irq) might
> be cleaner.
>
> pci_pm_default_resume() has already cleared the port's PMCSR.PME_Status
> and pci_pm_bridge_power_up_actions() has already resumed subordinate, so
> pcie_pme_handle_request() ends up walking an active bus for nothing and
> still shouldn't clear port->pme_poll when no IRQ fired. Clearing
> RTSTA_PME directly avoids the pcie_pme_suspend()/D3cold races, keeps
> pme_poll intact, and lets hardware raise any PME Pending event via a
> normal IRQ.
>
> Thanks,
> Priyank


That's a lot simpler, and after testing that approach it indeed works on 
my 16APH8 :) I will change v2 to use that approach.

I did have to clear it in a small bounded loop, because the pending PME 
doesn't raise an interrupt here. If Root Status is 00030009 on resume, 
clearing it once gives 00010009, the port's interrupt count doesn't 
change, and the port keeps waking up. Clearing it again fixes that.


One question though: pci_pm_bridge_power_up_actions() only runs when 
resuming from D3cold. From D3hot, could this lose a PME that the port 
reports on behalf of a conventional PCI device? If that matters, would 
you limit this to D3cold if it were you?

Best regards,

Ryan Brue

