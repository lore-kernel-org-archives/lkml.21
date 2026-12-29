Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798504480;
	b=SwFjvq/eCUimgwOK3S33W2tu/O+d7IFbPu/qzsRVZluFjDEzEzX9pZW55avXTtSoxrHX
	 eU2CgsGwYJfbh3xNDf4h3KNfxwwNP13O2/YrLw7klQp5+KNKDdznuZaV/2cl7QoaydRHZ
	 OYF6bhIXiw6dwFeqvuqGpc1LqQaH3uv6aYWvnyOgAn5gL21QjyDuVvZ56FxIW8H1i5SW9
	 +zqMRvSaTTkd0rV6Cm+C4ovmappH1fhfjYdnjF1TMRkGYxXRNEO0d7Ep2PWVCbVy0Nu6V
	 MPsldKjIIuJmzfeet/MJoHBGM6xvz/5nyti//0AZpfqaU8jbcAtWD1NIcZgkKMWRUDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798504480;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To:X-DetectorID-Processed;
	bh=uObl1jeKKc3b6W5tDZlNoX8WqPPXMEFj/amk6QaFDrE=;
	b=1cXsbHT0IbzVstS8A34eR8UAP7AjammqbFNCgURKsEMFpE48VY5XIACuGUtkBiKHb77r
	 wqDyZiMwwQjcgfA9MfZ2ZJGw+nYpPup2vPBrvjqhvRDbCEI/ms9aQl0pxYKRAo1XB4fX8
	 acyTMHd64wsGzhOlSX+6q9fijU/VLaJSa1OG4g45OQbLhUaQy6q0db/3orzV/hhSKmt6J
	 XUtwut9XCQcf6luX1nbBYmx6Py72fQ0Dpna688sNXgqbnimG41oHYD3cbuNLFXF0TTKue
	 5W6JJKhEnqnp/WqHn+EW3/o3DvuNnHUbeq/+uebWEbXWMZVq78OgUUktI3Cs20xfB1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=MGeRgEEY;
	arc=none smtp.remote-ip=209.85.210.100
Received: from mail-ot1-f100.google.com (mail-ot1-f100.google.com [209.85.210.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60BCA606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 00:34:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60BCA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=MGeRgEEY
Received: by mail-ot1-f100.google.com with SMTP id 46e09a7af769-86851905879so864968a34.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 16:34:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798504479; x=1799109279;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:dkim-signature
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uObl1jeKKc3b6W5tDZlNoX8WqPPXMEFj/amk6QaFDrE=;
        b=G9sQk78ysKLKlK59yMtCjTVmJnqvUbpoD59CJS+oBaokqlMUJMg40uHDopZGwN2rIC
         jMA4PY4QyuSJ8pL15/3NxYO09QK6cc5aVC+0ivIaw4aM/IL1X7FOvoNxgkxvmZaFPpFZ
         LlLw9+lUmNTMX70ERJmR5/o/aURREzZxnZ1E/L3uCsAj4+ZOMZpTmTJJzUNZC3cgcjGs
         Q8t4r/oCnlgkSp94pmxvgmRjpCYE8GtVBlFrxnjr/aesWGxyqCpFvkbKyGvhzyVYryU5
         QJw4b3FDpMV+SlyJNmtFFs1o6UwgFJJheU4Nep3gGRG13Ptd37x80sYwwJ50x84qqdbR
         UEcw==
X-Forwarded-Encrypted: i=1; AL+hErG1jsUL0z1rFVZ7ZUQNPhoW7MAWQnGb/MkKfhmCSEfZCBhWpJt3EAwChYxG8A1bYiVgeVgVhknLgR8Ua3Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHi5nZ4AiZjb3c31zlO5mzEQBm2BxClaDVeSu2p4mn3LpX/setG
	tPYI0ofJ1LarFNEY1l9ePrjRC94QS7xN86KC6I40m89A6IfCY9azKiimZb9ns3RGRh7upzJKmzy
	ORqw//PiplUyT4gEH3KJyWtpIXFPrbeAhVYMNu8RzJmmhs7ds7q1SxMmxX2oMBAUyElV+UJk0ht
	GnjOYLTbQqhRadao02TBiJ3QeYKHXQ1VmzQPt6YoBJ78VIaQzJHMpsCU4fuUrvntr/0OGC/AFW2
	5tFG+Yn6xPXRLWVvom60fyb
X-Gm-Gg: AZFdTZen7EleXJY4zaAfbH+ieolwjIVr5TadHJ881Hp0I445572OY51/G9hZpt1jU8R
	y6sXH2bA40ehaT8kMgVhpP+pDBZyhuCuDOwkf1TsR5/DApCbQYW62FaIusTTsVd0xVruMsB8OpY
	yxBOhdaRZtq5xTdKp82E84RQCFW0NE5E/oi7Ue8YsrABtiZn0qiNpBiMK1IVRf+7dum/6B4sCHZ
	8IzV5SvBYChAI8wbTtPFeuminqqgl9wCiV/3VJYXQ1+uU9gE7SgpdcVNGiX3AVa0B4sjxZGTaVE
	LWTM52qUpHGQNR6WfPPxIG+U4deVGVxXOwyJFmPIlBCbfzj1K7PKI21nG6jHRy3GM5VC7X5X/4f
	/dKqHs5oOl3vozg47OhG13GGAmz8555/LMuEHiDXOr+tLdgPsMNwNMyHvQ/mSxw6k4jdfmGcOvD
	r8IJD1bTooDHo4vpunglk6eJpzwZIWlfEwHN+oR5AlJJK0TQ5mmvfksw==
X-Received: by 2002:a05:6830:2b07:b0:862:bb04:b554 with SMTP id 46e09a7af769-86683ff5d5emr19109733a34.14.1798504479071;
        Mon, 28 Dec 2026 16:34:39 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 46e09a7af769-866ab7753bdsm420713a34.8.2026.12.28.16.34.38
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 16:34:39 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-92677dd0cdfso34525326d6.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 16:34:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798504478; x=1799109278; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uObl1jeKKc3b6W5tDZlNoX8WqPPXMEFj/amk6QaFDrE=;
        b=MGeRgEEYS0IxLx+im3OfCAIJDUGqmCmvfuWpGeG4K4bpfS91uxHvSD2zdkaqaOFDxr
         7qeoVGVJEiF01rY3jNuXbz7HQIVTNDLrnwxDejmCui2tyz0JGfWXedaAUX1N0d4itnTc
         cUn/sGxiAyJinIPAH5f16qQX+rjW9jtlVx4m8=
X-Forwarded-Encrypted: i=1; AL+hErFgzuzw5gW6nvl/c+8R5/ICQYK/BK9GRnunfsTu7MGV/gxbQCOGn4cEf1aY9hcqOhj+7IC+neLc4/RpAQQ=@vger.kernel.org
X-Received: by 2002:ad4:5763:0:b0:91e:b505:c2b7 with SMTP id 6a1803df08f44-9249fd1fc29mr413066156d6.53.1798504478270;
        Mon, 28 Dec 2026 16:34:38 -0800 (PST)
X-Received: by 2002:ad4:5763:0:b0:91e:b505:c2b7 with SMTP id 6a1803df08f44-9249fd1fc29mr413065826d6.53.1798504477876;
        Mon, 28 Dec 2026 16:34:37 -0800 (PST)
Received: from localhost ([192.19.50.250])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9249e3907aesm183526976d6.45.2026.12.28.16.34.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 16:34:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 28 Dec 2026 16:37:05 -0800
Message-Id: <DNWSOIRE35HJ.10YLITR5UP30A@broadcom.com>
Cc: <bcm-kernel-feedback-list@broadcom.com>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 0/2] drm/vmwgfx: Fix disabling several legacy display
 units at once
From: "Maaz Mombasawala <maaz.mombasawala@broadcom.com>"
 <maaz.mombasawala@broadcom.com>
To: "Zack Rusin" <zack.rusin@broadcom.com>,
 <dri-devel@lists.freedesktop.org>
X-Mailer: aerc 0.17.0
References: <20261228224846.1197321-1-zack.rusin@broadcom.com>
In-Reply-To: <20261228224846.1197321-1-zack.rusin@broadcom.com>
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

LGTM for the series.

Reviewed-by: Maaz Mombasawala <maaz.mombasawala@broadcom.com>

--=20
Maaz Mombasawala <maaz.mombasawala@broadcom.com>=20

