Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535282;
	b=AAGaPTXrVGq7p1MNxlYs7pb8H33E/lSTADUvQvVtBHyx3qoOPtfdhKdoRhKznf57njPo
	 wMnuamhAQ+8lO2G4hfmiNoiSVAhj9jPZEy0hx9t3q5Wa4UqUcey+me0XGTszwvwNsNswv
	 Pr2TQA7faD4UuHBF6b9YsdADDbxLTyFlwOpg+NiYRPDWwFVp9uP+1Q1dFO+8ZesmrkiUP
	 LkfzeUCxhNF3GpTcD+aK2zfHHobn/exhPcscaBWUG6G1jSOvFYuO8Z7tI07HhbjA16OFc
	 3Jt8lXIt7hV0pvzTch0shI2wYKHCytoEHc4ZTsjTkNBNJJMJw+5XpF9qbupFiwYPLBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535282;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 From:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=qubTKHiYYmtFiV8ZniWIrDmKOtRT8fxxQGYhO+iysxs=;
	b=qnMxSyLbG8AC0/QW7/ZiOhJ1/U+o+JyrUB83GqokQtTXN76e3Y+i0lNUZ79Fp8jfqmEm
	 xTIH3pvTB9taWhAATIxMueQrhDE7iD+DsF0bp8Yc2qd+LcbHix/H3g8aOXP2YsyY/RO4H
	 UUJ1HjiMJbF4DzLw0asNgyqSolP7/3KZE4SPk2BnhI3zw7VnZDQEuQ8XAxqNjQmYOWkdD
	 1VzXN6YuYBPskpaFanNR3S5SQ2hxWXi+uJ/l/t0QGPk0N9QoIbTxUQcyeCnQByqXZQsFO
	 99p5eZLv0B2gxn+ybzRMQRkPQ/wGelUpEUuGsNPFYF/HnMHRNlsjaj9ErZeqjs2KKfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XDp+IkrY;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GuM7As0m;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF20606A683
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CF20606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XDp+IkrY;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GuM7As0m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797535278;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qubTKHiYYmtFiV8ZniWIrDmKOtRT8fxxQGYhO+iysxs=;
	b=XDp+IkrYb2xEfaN9HKPXjN7Rths6fjI5NRsAU8UEyyfX7t1dcvEKUzq0fiwOgTP5LQGKIV
	mTN+qJHZVVyR7hI8RvTj4H98DDcJvkF7snDSuQ/tyrWBfIwfhb5lSHouBjOFUuCDT6RZSo
	WIOsa3lc4PLqtg/+noOr1cDRqXSDOgM=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-573-TpUCS_zkPo-I8w1WIe35mQ-1; Thu, 17 Dec 2026 19:21:16 +0000
X-MC-Unique: TpUCS_zkPo-I8w1WIe35mQ-1
X-Mimecast-MFC-AGG-ID: TpUCS_zkPo-I8w1WIe35mQ_1797535275
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bc3441999fso11940865e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:21:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797535275; x=1798140075; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qubTKHiYYmtFiV8ZniWIrDmKOtRT8fxxQGYhO+iysxs=;
        b=GuM7As0mtr0AdhAFF2+IVc0AowsQBMURUqpm2kfMzaYjcW77/lCVpaVvS3ojN/Nnaw
         Z2VUy/25c5RsR/wFgh+MR6Ey0J4JYSx1sqP6QHAX1zRmeDF3P0Af8QCSIxWJ3ZkTaxR6
         0vfmMzNb8dG3jd5PhCxb28GPZeDnDxnD7TIP2DqWLZTrMO0qpZPLQ43S8NnmL/r1KZWY
         MmM3OjEfZ1Hks2NN6GoK7JHD/TcwH7OY+8sCfnasv1j73o2K+mRLQM49XK4Lv0Bi830r
         iElJ32UTCf4/pLTUe5tPq0jdIit7BHpPUIhJEHuBHJwGwttPq4mMsjYKXWyBlef1zD4W
         JS3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535275; x=1798140075;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qubTKHiYYmtFiV8ZniWIrDmKOtRT8fxxQGYhO+iysxs=;
        b=ZwxHB531yKOAxSTXn8z6pBFlk2ItUlXnPabvLRe7vPb3FP2De9XCxNvw+JpzPPcykF
         QxJpxzcmrvk/8nMrSHPlEPDLGihydtZsEUp9b574t8XFmkE81fWIrMujsj1rLbLYMIU7
         yX19wLhJXw08WjB799O201hUbMzmdwE9BBBCoSZW79BLcTcM3+mr8mcclZrevjAleTYS
         FNhMYK/ElItz1yHF2GwVhxXgqLzfgpxqcZsyY+Op/L+IY7K6vSKZQ+WSTOCZgonGWvYj
         UDTEKncRCiAlEVMas3LXbhkJ500/OfJWiihQsAfuvOt3PoXKuVIayaq1sz6VTyVqZqWq
         Y2zw==
X-Forwarded-Encrypted: i=1; AL+hErGLl2gtm/rZEMniJ1Aco2S5sgfufnmdcpDL7xh//mSC0VM68GeT0iBtdMCwyReIuEHytOeJk69azY80B2M=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3MffC08bz9YeKF1utF/xdVN4ahpVEEqzudc1hVp/8h9snn4aR
	iAAgCNTRgz9hRnIGGVcNuwgwrXPYXYY2yG7vlgZuPQ5Zj6wiGe7bhc15W6s4Y2THirseo/T21gY
	wcMdDT/HdMzzk67iS3hYq5IfsYYMS79UfwTWpK0ae+R5AaCNmCRcRtWJikvGndvuu8Q==
X-Gm-Gg: AZFdTZfL6iaV2gk+76vUHlqmF2WxQUEpDGHjs+xEYrvwUGxpQ1wgbKfcdk8jMOMQrL3
	zMb/WoQHmbd7/qzeD9W5eml40/CSvZ6KcldA+IU8aU5jx91fvqGR1gC0mAQ+zYMKZgxOjUuzzEC
	7qGixSvleLi7sQle8ue1SVMoDWy+jrbYckoEn+HVEmAts+E8vv61o3BzxH08A7C8niLs8c23KZm
	7nM+Qt9SEzsu5O1xZV/gkXWblKrJAGIU5Pk21z9H7131JLZkWYc7a65QxBAOSaYn+Anc1QOxu6o
	2KwZsPyk3k9tYruK0/KO2TqdATcFoOcvIXPXOiRPW6f+tGsSm3ucg/ZyqVBeEgHcZlxQVMusFGA
	fwmntlJjMYlBU1Xvp3psK4KEVXu2wn1fQg3s6nu86VaIGxC1xA7+ZIEe0hV7wz1wn9qqyFkS2q0
	uNL5kjE1GoTO4dNZHNyz9XYncRU+BDk4qGMbdM/V/S12cu3G1AXzC5+B8=
X-Received: by 2002:a7b:cd85:0:b0:4bd:9983:35ca with SMTP id 5b1f17b1804b1-4bd998335dfmr73830165e9.8.1797535274932;
        Thu, 17 Dec 2026 11:21:14 -0800 (PST)
X-Received: by 2002:a7b:cd85:0:b0:4bd:9983:35ca with SMTP id 5b1f17b1804b1-4bd998335dfmr73829775e9.8.1797535274469;
        Thu, 17 Dec 2026 11:21:14 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eba2ea9c6asm8194777f8f.18.2026.12.17.11.21.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:21:14 -0800 (PST)
Message-ID: <90d678e0-c07a-4080-9bdc-c6ce3cf2e97e@redhat.com>
Date: Thu, 17 Dec 2026 20:21:12 +0100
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
Subject: Re: [PATCH] Bluetooth: btusb: Fix broken HFP over HCI data path for
 Intel 8087:0a2a
From: Paolo Abeni <pabeni@redhat.com>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Zijun Hu <zijun_hu@icloud.com>, Zijun Hu <zijun.hu@oss.qualcomm.com>,
 Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
 linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, Marcel Holtmann <marcel@holtmann.org>,
 regressions@lists.linux.dev, Kiran K <kiran.k@intel.com>,
 Adam Reeve <adreeve@gmail.com>, Jakub Kicinski <kuba@kernel.org>,
 Willem de Bruijn <willemb@google.com>
References: <20261215-fix_hfp_0a2a-v1-1-c9462f4592d7@oss.qualcomm.com>
 <24b3c354-8d55-4d8d-98e3-1ce91e572f55@redhat.com>
 <CABBYNZKUhAXdLTjNWDGbdAo43nD5=c_s+8HQ56LjRxoE_L-nxw@mail.gmail.com>
 <6b5ebc6a-9aec-4cb3-a797-d332bec6343d@redhat.com>
Content-Language: en-US
In-Reply-To: <6b5ebc6a-9aec-4cb3-a797-d332bec6343d@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/17/26 20:01, Paolo Abeni wrote:
> On 12/17/26 19:43, Luiz Augusto von Dentz wrote:
>> Hi Paolo,
>>
>> On Thu, Dec 17, 2026 at 1:37 PM Paolo Abeni <pabeni@redhat.com> wrote:
>>>
>>> Hi Luiz,
>>>
>>> On 12/16/26 03:31, Zijun Hu wrote:
>>>> Broken HFP over HCI data path is also reported for the Intel btusb
>>>> controller 8087:0a2a
>>>>
>>>> Core spec requires [Input|Output]_Transport_Unit_Size of
>>>> HCI_Enhanced_Setup_Synchronous_Connection to be 0 for HCI data path,
>>>> but this controller rejects 0 with "Invalid HCI Command Parameters".
>>>>
>>>> Fix by setting HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE for this
>>>> controller.
>>>>
>>>> Fixes: 3efdadae3a25 ("Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Size for HCI data path")
>>>> Cc: stable@vger.kernel.org
>>>> Cc: regressions@lists.linux.dev
>>>> Cc: Kiran K <kiran.k@intel.com>
>>>> Reported-by: Adam Reeve <adreeve@gmail.com>
>>>> Closes: https://lore.kernel.org/all/20261216005717.114512-1-adreeve@gmail.com/
>>>> Closes: https://bugzilla.redhat.com/show_bug.cgi?id=2596766
>>>> Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
>>> This fixes one of the few known 7.4 regressions. Since we are closing the net-rc8 PR
>>> right now, do you have any objections if we pick the fix directly in the net tree,
>>> with your ack?
>>
>> Ack, please go ahead and pick this one. I assume the one from the
>> Fixes tag has also been merged for 7.4, right?
> BTW the fix does not apply cleanly to net, because we don't have:
> 
>      { USB_DEVICE(0x8087, 0x0a2b), .driver_info = BTUSB_INTEL_COMBINED |
>                           BTUSB_BROKEN_HCI_TU_SIZE },
> //                                          this ^^^^
>      { USB_DEVICE(0x8087, 0x0aa7), .driver_info = BTUSB_INTEL_COMBINED |
>                               BTUSB_BROKEN_HCI_TU_SIZE |
> //                         and this ^^^
> 
> are that somewhat related fixes or we can ignore?
ah it looks like it depends (builds fails otherwise) on:

https://lore.kernel.org/all/20261213-fix_hfp-v2-0-2c796cdbe391@oss.qualcomm.com/

I guess we would need a small PR with all the tree patches, directly pick them
all, or eventually accept the regression.

/P
