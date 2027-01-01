Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798841744;
	b=M1Rmk4KwTzSN3wxrynISkYmXK2vvyLcA9qG9CYoUGtIqH8Aj0llCJZagSDF5aVCidkPX
	 HMKx24g/nJvbVEG/oa5z3fXFSS2MLQPcXjo6gFDJvannair40aaO12kHuHZBaQcxu5Tjr
	 If2VGRtZpW5kA2HRgpqSWUE9O7Si6rhe8WpStQBeiAED8LVkYytrITH4JHRPOcqYwGV/l
	 5b5AblYqvnXGSxJJupJUHmkcuJUNNzcba5g6kdMqov+wJ2QLxSC3BqLxEbHwPd7xyJR3A
	 K1LululzfUTNMmcrcH3jU77I/6D6mK8G8x4NGruTcdoDIBYB26OHKzmIDHmC/FD0FUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798841744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=dtibMQALGhtXCz35HUT8y6XuyFZxcNMv7O2xNaWWvrc=;
	b=PVzlJU5gbFjpTwBZmpC7XWsTyyjQ9mhehlIKhkOj3CK+ktizBAFpqxSoq0JQy0SjaA1x
	 +9b+m9tjv+RPySVG6ivytBglEKt008u0fL8sadXw//vFOJhbfa1+5OAUqsA8DGEmSaPl+
	 DOHjICsWtFxqcJAoQk0l6Sszpmgjz+tv/8N+wJfAanaPCA2vMcghKaCqiM9LeuNWWr7/s
	 jRKBHcmzzaiVml2t36lbAetLjc6mBgY68Pvgq55Uyb8J7KkP3/xbACv6gflsbc3wRBUMY
	 UNrjur0v2rjD1E7lNJsqe/WaAe/f55xg43nLYgGWumFYnzuKcHkvny/78iry8Tj9vmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yRC0ING2;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02617606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 22:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02617606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yRC0ING2
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so57611035e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 14:15:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798841742; x=1799446542; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dtibMQALGhtXCz35HUT8y6XuyFZxcNMv7O2xNaWWvrc=;
        b=yRC0ING24XK+RpHYzGq/NnsN4q2xvEvKFE3tZDXb5MjjfHFReVZNBm4gMJBw66QV3T
         yRmBsmLYlBOag8kPXd4I7uWoVyIlIQ7zQYHpkL/82vAhpWIhEvZ/cWCLWtpTcT3nnBwl
         0FODFDDyQYWSj7lZa2mjwY9s8aCzr8F2R6BEAgL58M50k1q0RVtSCZm78EgHuNQGwoW2
         mcIScxAVgFI6KBf8kaD/dj5TEpAUdhb+aheW+Wu5l4+xFYPbbRVPv5YJoAhknFwYlP+1
         hbbOZyeKMZnEvhFiZ4wTLBFsJ3t3LOAEEJb8G4hAgPMubsn2tSaliqSMXrXRapKS/M6e
         wB3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798841742; x=1799446542;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dtibMQALGhtXCz35HUT8y6XuyFZxcNMv7O2xNaWWvrc=;
        b=CozGIYb/zt8CtERntYmZ1+qHSSPSnGnDo9s//3ESo+kWufjLcbKP96a1hcJj9GEgtm
         Zi7frbLWL0uKxaNZhiYIuhgCUEwgjYgQlx+lfoYdEFQCtudI8ltyTxBrylk66BWGSAT2
         ElfyFxT5b7Uo5m4vB8DXU5QZKaQWkQ8d7tbhmnxT4xb7/Qg1JmxOn/w2G9eoRgGfARoD
         UdLU/PT1KT8nAdurOPKV4a3IpRO+XWJiaJuBL7rdjEG14hXRlss1i8okozULTDHhr0+r
         eHm0tTtvcntWoj/B7AQ+mJ68tkpl5HfG6wdHTZCsYrl4DWPhAjXvsBBYgjagvTIRQa33
         najw==
X-Forwarded-Encrypted: i=1; AL+hErEE+1eU2R5oYDvG8XIvgQOrJHte74CaFZ3n2azSqaPlPQy/FrQeHbs3n3x9OD5goSJ8dPxY7G0z+JLWm/o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuf7M8xeYq9nohnyfTZGnN0G0zbffQGHkWU+VAq2CTcB/MYN3y
	zhSdj6xjRmwhDtxdfqkqZD54gtD42ruXelAT+844Oup918qz6aTog8M=
X-Gm-Gg: AZFdTZeB39sWD7yDxMcp/7YaEcF3zCYXA7NskrBjZbHQi0h5T8RffIiLdNZf5xwVhU5
	daECGwTaCSfXU4REVxIK5MOcOpi5VDrf+eMu/iOPTnySg4rUZQIgbQEhpB4/j6nt6sGbniNb26g
	in/hyzwLoPSZds6vcWXY8c6gamM9MFyE7S6POEkren0bGhUEImwN0kh3M1TrhWUUUdYG1gx4PCT
	rn1UOjY2ojs3NTDwze0Q6vG9+o8CJd/d2WYIFozFTcDYvYb/6RvDUrzfmZeIiVeOQ6GkH2ICenf
	VIuM18rKV01PoUvlt6kxtDimQ7iTNH7usaM0hR7lqitXBC+LqT5ct5O3UEz0I6y4wMqZIaj8D2H
	G/hgzuuIbJshYIlcHhI4F7BVWxq+oFHCCngeixjquqD4HEXcsP7yUk9nh1wYZigkK37fxapikJZ
	IZYLmb1JAwR0qK4iGB6/23N03IA4rcnsy82YMW3ziRnIXCjnWzaaoKzeKty9R7RlvmLftrKxryV
	XizkVc65drxOcCik1TWIOiyfRlJXQAdXyCfSzujn78K3n82VjS/6romkf1AQz/kc8T4qVoYDmkr
	1L6XAoSaY8Yb1VKO
X-Received: by 2002:a05:600c:3111:b0:4bc:1dce:fa57 with SMTP id 5b1f17b1804b1-4bdcf8c1317mr514784765e9.35.1798841742127;
        Fri, 01 Jan 2027 14:15:42 -0800 (PST)
Received: from debian ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf3baa405dsm395746815e9.14.2027.01.01.14.15.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 14:15:41 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: petv11@hotmail.com
Cc: shaggy@kernel.org, jfs-discussion@lists.sourceforge.net,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] jfs: reject an out-of-range dn_maxfreebud
Date: Fri, 01 Jan 2027 22:15:41 -0000
Message-ID: <179884174156.3631620.2540352018261541108@gmail.com>
In-Reply-To: =?utf-8?q?=3CBESP191MB28727A062E1D7FCE22C7349ED82FA=40BESP191MB?=
 =?utf-8?q?2872=2EEURP191=2EPROD=2EOUTLOOK=2ECOM=3E?=
References: =?utf-8?q?=3CBESP191MB28727A062E1D7FCE22C7349ED82FA=40BESP191MB2?=
 =?utf-8?q?872=2EEURP191=2EPROD=2EOUTLOOK=2ECOM=3E?=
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

On Thu, Dec 31, 2026 at 11:36:12PM +0000, Mahmoud Ahmed wrote:
> Tristan Madani posted a fix for this in April that guarded the shift in
> extBalloc() only. As far as I can tell it was never applied, so this is
> that guard plus the mount-time check.

Hi Mahmoud,

Thanks for picking this up, and for mentioning my earlier patch. The
mount-time check is a good addition.

Since the check in extBalloc() is based on my patch from April, would
you mind adding these tags if you send a v2, or could Dave add them when
applying?

  Co-developed-by: Tristan Madani <tristan@talencesecurity.com>
  Signed-off-by: Tristan Madani <tristan@talencesecurity.com>

If you prefer, Suggested-by is fine for me as well.

Thanks,
Tristan
