Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797564111;
	b=1jS2+kwDlBNQc7UEetNIrQlYct2oDZkXJ3LajweqRiUSSTwbRbG4Gojfk/EP6C4LNHce
	 6fS/pKjAz1MOfPVKGLaszYXtXAWXbNyfFMWIhVKMpmzBbIfM0HzBsFwVHRpnEC/c8ubKs
	 PepZJbVraj/pGxHg5gI4aTo0+/iGd5o9FQPTPAOe4mU18YN2GQu5Q5WTZy3ssOyHWMXDV
	 21OfrBQkjHHOTPUt59n6RQ31/y8KdxIrweKPceMQNFmgsP+5PQfQv4d7zaIShE+WxZgwe
	 /ZehCcmYT/Ha9mE3Fc5mO5vlAqW+RRsUVjYWICCtafauozKufV7boIm+OR6YKUSsHfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JK6hNZ5vGSm0ZLrde4Ecg/9HrKu8ajRdT90K+AfeB80=;
	b=20vW8HICIG7QQ5qxhmabV1mRBuRoymFjqXrRi+36eHb4XWuJZPOy0u4hW25Uh+12G/ik
	 8m9WpvodR+6AfqfB+ZHa9prPGcMoWileWXjrDd0A8IptmPzrYh6FC1yuon3JRb+7dBQUH
	 hI+pC6OhbWFjLOSGv/BSewVePPuohit+ViHTjzrrdewmsMsjzIXHBA2lI+4avud4/khbK
	 oS3aCeDgIYaMt4VzuwWNTAZcA1Wyi2GUzERlCOJEhQklpm7FNdswjY5A+qVzsyJ+Nsncf
	 LNyx/PSIThHmFY2yyHR5vIbatxqeImltW2mj2mlPCfK9J5dn3qyMVUoxUyo1BHWXrgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NDNgda5R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19118606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:21:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19118606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NDNgda5R
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-387486ad5abso2538822eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:21:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797564110; cv=none;
        d=google.com; s=arc-20260327;
        b=qSRDsVK/dBVtOpftFVIM5qTeH/CBstHDBj+VotVzmCi8KivHK1HNQf2kKYwiXPOdPl
         pNmq6RLB4p5Rx5SwqasNkjVVph+dnAgu7HjB+U7WuFoU1cfWcvYiWtfdc19dwtXjANyn
         w3wp2eXbhBF4UUMigKaREl3uiiD1lV++A9zOpnwSfUIsZsAbBM6h1PCceaAUkUmncsoo
         GxefwP4Rq6hwoZsTDWDd7F9Oci0riD/qOcPBhNqEfIcxJl9JBuWtKvqEPuR+mWaD0pMN
         aBD6oB1A31bVFtZNudEDibta0fVV6Smwk4yRMB5ycnVffbtc5mDfqkDSvCPqgzsb1eVq
         TDaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JK6hNZ5vGSm0ZLrde4Ecg/9HrKu8ajRdT90K+AfeB80=;
        fh=hORsx7JlxuwjVpw77Z4ptK3ilEz6TcB6UNYo9w7RYUA=;
        b=OlSQQRcOWs0NcB0wLWfqgT38+FBVHL7FEQduZ6nU/NaNaykZhsuWaQFapRgixXKCes
         j+e/C6DCr8vOeU3LQL7cVE5+ee75HcYibjNZp27zEx+K53bRYQvrSamfKcYyS/3O+Qgl
         3IS+uHWD1qwTBDXbr607434+uIFD6zsZv6rNr+gi8wcYqYlNWMGA8+AZ0sSq6kdT/1WZ
         kiY2efYiJ8IN4UNWK0VvIQDWzmA02dlzOp6V9ubm7hUF6BiU8zBw30jdQ4egIp22R9ZE
         p1kK9+KqiuvBsWcMxCEzE4naTKPIwOxDRwCNucIu0ZpcL8P8kl7oD3hOf1JHHzodZkPb
         8KnQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797564110; x=1798168910; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JK6hNZ5vGSm0ZLrde4Ecg/9HrKu8ajRdT90K+AfeB80=;
        b=NDNgda5RIfH9/IzWFXNjpYK+w+mRgePifaJoHysEzMxjsWPTgDgAPobVl5Uo+X6OZg
         1gh6hTmPrU++YXC1D5nrGU4p3jW+OzuOUooJz080VnVlNDbo68GHjsk6yPtb/H8tshCY
         7LBynqxfRQ/Vh9dUUHMhcGTyVKxQFgxh84CQeHdosoevkhfi3ZSVj5NH9i1CfBuxQTMj
         LChdW4Q2+AzeY1LQ5ctrMFM5ShIIENalqrcaG30oM4lpJj7f6p0r/fhgHqn20ONMM6E6
         NzOQpot7FvnkxD44Apfj5t79Tk3O/y2CnFG1qKIt/LNHloWk97CKlbO6PtGPoLTd0DX+
         1ppw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564110; x=1798168910;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JK6hNZ5vGSm0ZLrde4Ecg/9HrKu8ajRdT90K+AfeB80=;
        b=X0mJddk1lhpVzQ+rN1qpHRsT0oixAJT+ftZl6gJrGzwHhkf+Tfm06TX0B6SnM0tiyW
         og5g9XMclPOyTeNwYHHQU8XABnE2n5BCN1vTjo/r0qIVKAKFPGqstVADWTxKpUw05BXi
         ZtVjO1Nh3DNZiOm1xLs4PnUl7L6v0waRA3GRpvahV76N90Ro8EdXrayXzOt7AyGEjCWG
         9N0+s3cMLW1fZu61jyTlIfoNBUXJjxP+PSEAo/Xcs4BJ4kReboaOUzV8eDf6H/RtwMxc
         WN17yEeapxKWE0Mi0zFNYhK4yN49BC/keJsdVQ4U2T1YrvpQJd4Rncmxtp2zJ6SWRF7s
         W8KQ==
X-Forwarded-Encrypted: i=1; AL+hErE4nF73uf30300RUpiWU23O9CIrjG7xFSd8kCTR7/U03hrpxKdt2rWrHzGlVeK0z8hEoAafba+Y8s3N4lQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZ42LuufMb7KMwEnnmEilapfqnFtLAr3V0mBh0G0A1A4vBHIj+
	705xsszAn/KDXb4OIKlXvZd2RBAqgL+rl69pYFq4wPNdfwvfhZycv60DEOMe9VYWPqrBg0c1+N/
	BDgc4LPxMTgKk9puX83PqTtXChGgiIk0=
X-Gm-Gg: AZFdTZc3j7YflWOa/O38TlFEdgepYFT+zFu8AFbviPx17P/dWrc1bdbS1gWCUr6LCwb
	55weM6luUQ3oe593WoZvgmhjYdzhMwZhi8Z8dCXrSkvnNKMtZ0u/r7aT9MIr+ajUQieLknN1Z27
	7ljnztz097bzI6ydHGAUJ7NUC2wVaXIO6kLgmmJchhYqd6Pe8cJBvL0GF2Bxm6iUOWV+WE8I9ie
	2TWVbSDiusWQjuVPql2/hk/Zcl7UjSDZPj/hIyyYNlbXCO/G15OZBX4XWMoNmxlFVgFJD84uw1S
	qLg+XORhkZfuOcucvwch/Xuv9Ry/tS7Z1AVNBYwpWXjpUjs1KDlY0JtnWKfvZdpBRElFrm/Gkxg
	aA30y/5lIkzsSH/Jt7rHhPoGpKJzcSNagtpj+nYEFfOHoBTj6jLZT48nKlV+NdMT90kbsK96mA2
	3a
X-Received: by 2002:a05:7301:e22:b0:387:43db:4d6 with SMTP id
 5a478bee46e88-38a84d4023bmr994843eec.5.1797564110060; Thu, 17 Dec 2026
 19:21:50 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208153708.130491-1-tiala@microsoft.com> <179748894334.62896.6855413115132089696.b4-reply@b4>
In-Reply-To: <179748894334.62896.6855413115132089696.b4-reply@b4>
From: Tianyu Lan <ltykernel@gmail.com>
Date: Fri, 18 Dec 2026 11:21:34 +0800
X-Gm-Features: Aa3M54rFGRTx0C7Pmq9cBAaeqEP5G5XKZRSp1NdN7WwTwIGER78E3ufFklIwEgM
Message-ID: <CAMvTesC2mWkyf9oJCrgF8ogvDi85HVt-P0xxc095TqO1NTSgKQ@mail.gmail.com>
Subject: Re: [RFC PATCH 1/1] PCI: hv: Keep MSIX table decrypted in the CoCo VM
To: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Cc: bhelgaas@google.com, haiyangz@microsoft.com, wei.liu@kernel.org, 
	decui@microsoft.com, lpieralisi@kernel.org, kwilczynski@kernel.org, 
	mani@kernel.org, robh@kernel.org, Tianyu Lan <tiala@microsoft.com>, 
	linux-hyperv@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-pci@vger.kernel.org, mhklinux@outlook.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 2:29=E2=80=AFPM Manivannan Sadhasivam
<manivannan.sadhasivam@oss.qualcomm.com> wrote:
>
> On 2026-12-08 23:37 +0800, Tianyu Lan wrote:
> > MSIX table should be decrypted in the CoCo and hypervisor
> > may get guest interrupt information to emulate
> > interrupt deliver.
> >
> > MSIX table locates in the PCI Bar and these MMIOs are mapped
> > as decrypted now in the CoCo VM. PCI device with T-Disp support
> > in CoCo VM may support decrypted MMIO and so the MSIX also may
> > be mapped as decrypted in the MSI core code.
> >
> > To keep MSIX table to be mapped as decrypted in T-Disp case, remap
> > the table in PCI Hyper-V driver and T-Disp capability check will be
> > added in the future.
>
> No sob? Please read Documentation/process/submitting-patches.rst
>
> - Mani

Hi Manivannan:
     Thanks for your review. Will add in the next version.


--=20
Thanks
Tianyu Lan
