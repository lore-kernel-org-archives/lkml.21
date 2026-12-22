Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958716;
	b=1RGPvjZeN4y3Aw0T7esmM0zxNTY1CowF5vRgckc21+Jxdsd3mLcDDdzddJS25SvMJLqG
	 ZgfBpbRZwWFNAMRvLFVZ0km9U+bztg+PUrFajOLdJWhTxMS2iziPA/0JKLGFhSgggMOEy
	 pYH/pS2vcMWNi6g+Ci0CgkH2dzR/Pvg01MBAPbpQ1mTpue4gZ+mt6Ua/IhmcedyH+VV/L
	 g1kTwlOcEMEsjD3329YiiVgdAFYxrgKlq8vkXdZQBGu+CftdPPu+GtV66PkyTjYjA8Mik
	 XFFSHZvLDY11YrM8VBjCMsXAyYySeSTUmmTISXVpZ9QuddtkiwyhkxPV/guSCsBvLsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:User-Agent;
	bh=I1ownCMJLOiQT5gsahfJ5Ru5cy+EZIUaHjdEFG/UyK4=;
	b=gbH6h2zEWNCzi969a4neP4tl9aWPaA1fC+vo0qpO5sy8CY1ww7efQ1ICXruBM+NSZRGx
	 aGEZHx8oLski+WDhuL5SynOkywPsmdJbN3kZDw1eKVeZi+VF5MpElWnlf8xeBONhJi5DO
	 Ly/+ba7SFoBolsYAk0zR8asteHkmJ8ZfFYaToLjIRhaRvHizdYS1au1Mh31OcaQKPi90n
	 RhUDKI91uE3BizGKWmiQYDNogyb43nOD6copgct3QmlyY8GrHjMnWQXEwjxjIMs2yz7Um
	 1a/jKfqw9eS7oSCtbt9rD+6BAA1odN2Y7Vi/Og8/FOG2fZP+CDL6PF/hH2Uqh2kadkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="TxT/TSDI";
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40BDD606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:58:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40BDD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TxT/TSDI
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1bbf8d5afe9so685847c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:58:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797958715; x=1798563515; darn=vger.kernel.org;
        h=user-agent:references:in-reply-to:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=I1ownCMJLOiQT5gsahfJ5Ru5cy+EZIUaHjdEFG/UyK4=;
        b=TxT/TSDI/ucxGGAkjpZbPCYIoc2Ux2Fs64svsb2YlBCcachlvYaFpnmDVPNa68fHny
         QJpl9zeswxFp2jTzRsGXGv7dAFfKFx4TRXURUzLwOyWpjje+XGeAMPGdaHqXoO1yMZnp
         MbQdej9IMH+Ly+8pr1gW3J8PUeEnq9Bja/BrLXrw3MoysNOWsruZrDBiIA35w0zV7xQp
         oFalgE6l4qVocGjEL2H7ElhLd/HNLrnGXGWOfNNkYtUgeVQNRH9R0vEBtivjUWPMOT6i
         ri6WTgNsYbjbuN5sGtUxlqL8IH6wFlyZQAeBMCdyNtwr2HFgJTWarIkdoDNidsvpkhj8
         PhNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797958715; x=1798563515;
        h=user-agent:references:in-reply-to:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=I1ownCMJLOiQT5gsahfJ5Ru5cy+EZIUaHjdEFG/UyK4=;
        b=cbNSnSH/4kJDPApynFLDgNig5Hipd7z2Bns2fY/bZ/+BYVqKNXnxAO90/nSK4EcHyY
         JZaS+O3/WK71zzDFPs28d7lYZfjJ7OjrHs2V5SiQd5NdxNbVxGxXncx8g3fxz9K/jHJm
         f2O5e8SzIjHR/+3Ql6R5cpamhGCIJIRmDUyQ8QeTiMKB50p/Qz97qTdbUs7qi08E0DYH
         KgPhWnPSwjq8/A0ZppxT6X4FMPEy9mwPKaiqSu/bHKQ3iA1bzBTfzRXqtaY7zfKUj1ET
         zQtjXNsiNztQw0UIhW7oO+CceYNkk/cBqIK5DsNEJBKXcJy+CkqcOUCAjnA5VF/lVj1R
         PoEQ==
X-Forwarded-Encrypted: i=1; AL+hErEOw+SxBkRgvPXZ1Yt5smZ1V+UYx9i4u77TMLgNrir2Nn90JOZS7RJB2+kMg189rI+Y9VqA7pCoqeoGr5E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjE1FTuWJr/ZjVDVIee8wVYOhNByQvh0gRIaFhxzHNzgii9Lcc
	wZSd9cQeo6n3cUotHJiXJZjOpdeMH8ho1JTwZeF1ir4q0oXAKBYSYcfo
X-Gm-Gg: AZFdTZdSZdZssFkgXnCY15muxcSYhP7trWEtvd07OcDoOyxZLP/UrhZ27EogQUhOETJ
	YpUOnnfm+4w2/Y1L8HkLNldhLBWW6Fsiqcv5PThyrEKGfkXukrMhNzeYNEkgwwAj4kHwLq5W2au
	8OsL6vXh8h0Pqp//UwwtibwAmQtQrDjR7T1kYgbn3TYCyASfwowaIFE5SlYV3+elEx6Hf3yF3mM
	2SXUgdJTd19G6/xrXTbQDT1Ba0hMB1Zznzxv0Lv47yiLwd5mSueAsaKtOurvnARb5xH9rNkxDwn
	RvDfi4enrAJCYSP4wlfeUIgbbVj4hp9Qm8M319neIS9kI5dkxlB5lzZEVXyXhMj6GlKdehLCC/S
	ONZPWZpZmbtdqF6FH7wBnXrJSyQGXRFU1osP/J4cM1WlNRxBh5LhZr0ruVUb/m/31K49IxqYuhq
	3uRWMQGHex9NVZpVEw/eBJBU4iHFkYgTggJ09ObSUXvALI+VBU03mAVQIjK8+ddM8AEe578ZwRN
	0rgs2r0xZbN7MamjOlKRVmQcErXbHTx7XDKU7qfDhssrUGFjroeJWa2HomsPuYXTQqoWxcP3q5g
	tDrUW2XjvXHLgzxnSXDfplzrYXd1F14ruoUzenDaRVBs63fDfGTvoCx67LenEZ6RKw0nWpgn9EC
	jo6EkG83aHaYP0wAspVasqtmlYru5eYHH5ryLTUd7
X-Received: by 2002:a05:7300:504:b0:38a:b962:e61a with SMTP id 5a478bee46e88-38b180cde8fmr3478019eec.4.1797958714993;
        Tue, 22 Dec 2026 08:58:34 -0800 (PST)
Received: from asus-ux3405ca ([2400:9800:1f6:3a00:967b:ab4f:b587:c7f9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337c55sm35052953eec.10.2026.12.22.08.58.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:58:34 -0800 (PST)
Date: Tue, 22 Dec 2026 23:58:30 +0700
From: Muhammad Huda Nugroho <mhudan21@gmail.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Krzysztof Wilczynski <kwilczynski@kernel.org>,
 Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>
Cc: linux-pci@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] PCI: qcom: Do not power off a PHY whose power-on
 failed
Message-ID: <20261222165830.Pf13E%mhudan21@gmail.com>
In-Reply-To: <20261124151615.SjIkx%mhudan21@gmail.com>
References: <20261124151615.SjIkx%mhudan21@gmail.com>
User-Agent: mail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

A ping on this one, four weeks on. No rush intended - I would just rather
find out it needs reworking than leave it sitting.

It still describes current code and still applies: in linux-next
next-20261221, qcom_pcie_phy_power_on() answers a failed phy_power_on()
with the whole-list qcom_pcie_phy_power_off(), and still returns bare from
a failed phy_set_mode_ext() with earlier ports left powered.

The one thing I would ask a reviewer to weigh is that this is not cleanup
hygiene. phy_power_off() on a port whose phy_power_on() never completed
takes phy->power_count to -1, and that outlives the failed attempt: the
next phy_power_on() merely brings the count back to 0 without reaching the
provider, so the PHY is never powered up again and nothing reports an
error. Where the PHY has a supply regulator, the same call also disables it
unbalanced, which the regulator core answers with a WARN. A host init that
fails at probe is fatal anyway, which is why this stays invisible there -
it becomes reachable the moment host init is retried on an already-probed
controller, as qcom_pcie_resume_noirq() does through
qcom_pcie_host_init().

Happy to resend it rebased, to split the phy_set_mode_ext() hunk out if
that reads better, or to drop it if you would rather this function were
fixed as part of a wider rework.

Thanks,
Muhammad Huda Nugroho
