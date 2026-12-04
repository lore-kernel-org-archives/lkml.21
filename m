Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385430;
	b=aY5bgrlb7wnnkIsuOryfZEoJdxJCAnnCREZSPM+jRYoXDbqlcwVLNS6ufLp83RCWNp2/
	 cT1Kt9QgdnvuGTjP2PsMIAwPzmKdPv5mRMH6f30pAks4WkpF+va9HQtrHS3/98ydZu1+7
	 RpFpYUobWWl7qcOGGNAXifWrlVPOZfINlKOBjRPNaIIl4gWma2h39hDMG+jVbScDZpo1U
	 nUnxxVYKnOCpZ6ZrugmQYTMRzabVBQT3bnSos36My4RIzmHA7ugJ+F30h9PnERlEbQkzV
	 lvrZrpLptTyn44P0MboWyspQNiW/YPrgr8OpFBd1WMuNsc01PlV3RJUGSh5rGc3oxgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385430;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=UotlfwNXyvkiWoLmq2h9VyLz9Jp1JsH+paai3/WNlNs=;
	b=jGmsMag8ABTIMHDp0BFjwYjQRr/2IMYedp+fTCQyCU95A7mhWCJu3XdjESUSBAip44Tx
	 vqBC/bFwdAs+2ICK6ix5gPR/6k77IoknumnuMPrHhbojQQVuhsXK5fez4zRIUTYAOXq+S
	 itmoA9gELN8OAxgOluoeFJn2k+D/22nXkW2jL4svIWY0DwIkzt0j3uEcK4YiAPbN67/Si
	 BBeNafI4uIGpMFc4aVyAUu3LvGUUhPcjIc9yttoJsJhqzQjGdhQxSj65DufUALrdDsfOr
	 Mc4fjSjkHiInMaLixgcucV+Mlg+ipd9PmUSjSq71/WKk1eknmVYd9hN2HRNN7yUkC8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=doSUwTNk;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=UNYnZsFy;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DC03606A32F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:57:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DC03606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=doSUwTNk;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=UNYnZsFy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796385429;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UotlfwNXyvkiWoLmq2h9VyLz9Jp1JsH+paai3/WNlNs=;
	b=doSUwTNkfl1P93r32/8j/uC/jLQghNVvytOxfJ6FPq0YW5YZAdPvGa4SfnNkNOr2Oii/sG
	jFuyyX6EVvNiWTcWIY4bCl/KRWy9J/WWSLRX51436a3GHhMsPRd5Fj0uL+ltm2l5xNPhnP
	J2Iao9P96ap1c+tin9QH8ZtDpsPXR4Q=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-371-RNaAnozYNdemu3SaiCuLKQ-1; Fri, 4 Dec 2026 11:57:07 +0000
X-MC-Unique: RNaAnozYNdemu3SaiCuLKQ-1
X-Mimecast-MFC-AGG-ID: RNaAnozYNdemu3SaiCuLKQ_1796385426
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-49953abe51fso6143275e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:57:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796385426; x=1796990226; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UotlfwNXyvkiWoLmq2h9VyLz9Jp1JsH+paai3/WNlNs=;
        b=UNYnZsFydfIeuzBkCFPyHewvK11NYPAlaHMGTCYnSPTAIL1fIIVEVjw0dsvZtFroWX
         Ss17fuTi41txaQx9lumoKdyF//QlQS881IqbeXkvKYmRss/xwHITgMSoB+OP99CjCIuh
         KQo/2AmkbdSkqiMGJzfN1pd4N4i+ld0ovs6omx8mlR3y5zyYbbm4sQbqjWGxEehRjoF/
         ROPigLwC9s1mnEwruGLNFViDgbNctHFaG/w/1Eshe9suOSDM80BRVQ/66+JeNt/MCNZs
         +SzuLXnHPmTWNzV6gPX6dOKYTAc9hbozqhlh3NTbjmD57zw0QVe+9CoNGhY6ElVI6jfs
         ryvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796385426; x=1796990226;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UotlfwNXyvkiWoLmq2h9VyLz9Jp1JsH+paai3/WNlNs=;
        b=d9eImvGKtgEAdptOjln5vNoE58/vnGZw8zWS9IKjXSGqeJgR195RF+3NcfR9vqtxQZ
         KoWq/yfIrlW/4yTcnXhfnkiEGEnLFoL5nW6zphgEzQA57ze9GCb/tOO8rRrmlyd8idWn
         VUOmmfOXpAuoLGN79S85tvusVyUiPKXp1Zbzcwtx2dqVbPELwppIbOUL2+MEgF2qmP13
         aXq4fl/puB50GojFbxa+l7YQMiXNVIoy8eYIyuA7clyGtV3O1ZH/dZiUA2EGgRJ0Wv99
         HysVTyfstQX/lPAMm5y4ZxbF1a/gJkwifpLaA8kTTf8qv3lc7l2KO3d9jAWqNBUhS6zk
         CUsg==
X-Forwarded-Encrypted: i=1; AL+hErFCdvxxybrSOgdQ1CFZXmwDI9b8nj9JWAUn7PVt3vIYTeH9rVTTsHIujeAUugU2zP8ANi118DPaAcmWBuk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8IAONfW4zdwBlS8ddFLGk44iqpLfIlkjdwTwDtnqi6a+iNWPfa
	T1jpPphJNuaoEHI1s7xJKOId+uMgTZSyHotZKB1erFwIFzSIlctYa9USS9maP6tf/2V9AYUDRuB
	t39XFpn4kPjt3Ywv2FA/wLT99PK46YVqb/3cBWUtrJShs+SQUC02DPkPfBzl5jV6wXg==
X-Gm-Gg: AZFdTZf8fq7rQaMn3RWm0UZ46319w+ki/6G9GM8g/ZCBm7+jmL+zh7sellrWatkgO7t
	WoMDZs0WOdg5n2Q161ONL1J++jtb6cbtLfqjYqXqkJPNvxpJ9vJK44AJgPHJGxcZMgijjAUk8f4
	Jy6U6vtDJg2xaeNwa77c/yJcGgDE3n72pR07JO5cs8pOF00z9Punb0BiWe7969S2KEQEGcB08TL
	zYaYHp0KwxsoRD6+QkUrF4NwrZiwy4rZs20WIhDOzcx95OHwtN2SSN5iqO3uSFxw52rmfxFkEgb
	pUpTT4B62jqCKa3H7YEU4ras9bDZh7nAuQB+AjaLbvWC0D3GGpDtYM0Ta62sh9cgTcn6INDaLOe
	dSmD2P0kNZS00vYwR0sbUyOFLBYnRgbeHwriXD4A0SEqaBYXS9RGi84oFBYwetgVV2ywP2lcdQh
	GZfqeTZg+PXFzkp8m5GgFWhDnS+V6EZN2C5m+Q9Rx5k5PeYIzeNgV59vMfxDNRgiZQS6d/u0SSJ
	yFE9NBVLL1GL+ja+DJYAPrtW13vsWynh5oGbxLGtHcOMmpBA3SXL9k=
X-Received: by 2002:a05:600c:4fc3:b0:4bb:52d8:73ef with SMTP id 5b1f17b1804b1-4bbeb913aadmr33515345e9.34.1796385425837;
        Fri, 04 Dec 2026 03:57:05 -0800 (PST)
X-Received: by 2002:a05:600c:4fc3:b0:4bb:52d8:73ef with SMTP id 5b1f17b1804b1-4bbeb913aadmr33514865e9.34.1796385425471;
        Fri, 04 Dec 2026 03:57:05 -0800 (PST)
Received: from [192.168.1.99] ([67.218.237.198])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe008d0c8sm161108385e9.6.2026.12.04.03.57.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:57:05 -0800 (PST)
Message-ID: <619edf4b-b708-4f11-b5e9-03668e3a0c54@redhat.com>
Date: Fri, 4 Dec 2026 12:57:02 +0100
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
Subject: Re: [PATCH v4 0/3] Add read-only SpacemiT K3 eFuse support
To: Jiayu Du <duge1256@gmail.com>, srini@kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 dlan@kernel.org, troy.mitchell@linux.spacemit.com, me@ziyao.cc,
 aurelien@aurel32.net, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, p.zabel@pengutronix.de,
 devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
 spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261129144250.3212056-1-duge1256@gmail.com>
Content-Language: en-GB
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <20261129144250.3212056-1-duge1256@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Jiayu,

On 11/29/26 15:42, Jiayu Du wrote:
> Tested on a SpacemiT K3 COM260 Kit. Both banks returned the same data
> across repeated reads and five unbind/rebind cycles. Reads from the other
> banks returned zeros. With the separate K3 thermal series applied, all
> seven temperature channels resumed reporting after each rebind.

I'm working on SpacemiT K3 enablement on the K3 Pico-ITX and looking into
the SoC thermal sensor support. Your cover letter mentions testing
against "the separate K3 thermal series". I checked the archive, but didn't
find it, so I wanted to ask if it is going to be posted upstream soon?

If there is a public branch or an earlier posting I missed, I'd be happy
to test it on the K3 Pico-ITX alongside this series and provide a
Tested-by. Otherwise, if nobody is actively upstreaming the K3 tsensor
driver yet, I'd like to pick it up and coordinate so we don't duplicate
work.

Thanks,
Iker Pedrosa
