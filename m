Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796193677;
	b=YyVPuwqZvVdNaT6U+O9SbQhLepjzEiTYVxB0t4LEFBpszAP3msVoKN5mGtm9MLV8A+N2
	 anjFTffdrQ/alXm/EpqNlk2xZZtEvwzkU/UCrMgkJ8HmAmTlqa9foyn7S03Xh43e0Y+u8
	 da0lebfWHL+qJISTfX2an1Os/FNM3gmIM4esaw/aIlbpNKb4UJUO1f/FaViG8xJLcmaSo
	 rZvOa/T84Sfg3HboIpWmxguGvAzKdjqN+JQNVNQuJiXgmwj5DNbytGaf/aKr2fZhlQ4l6
	 bf8KXc1ekH5SumR4TQ1Xcup7ZOBYHhY0car1+xFCqJuBxsRIeFq3UXEb9gZUfhbn+lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796193677;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=1m/5R9Rf8K84JoH8xKl7VGCTid+jgtdrKbW/3ToKXmc=;
	b=BmziBZlbolNhfccWFmTCjDCOySoyl20B/WoWSJ8b8wB1+BzjjlMsWEK4IaugPEbmiiLP
	 ZiH3fIS1eNeDsD9/OT8LJRyLm44xj6mcYxQH8z+oqGlVv9TpyNHgD7foJV+Nen9fhp5JJ
	 MWb4hHXGdPFgaJiFtvZGwQwm026c4+14AZVhmE5S1aWhyAMaHMNFpwHXQw+sXdDpnEIgp
	 gw1cmO3fQC7qFjQ+qYoDgczfib4JceJJlf8s2cV5WcYe0kLU+YZpuOs1Wjvo/3Zf/RXuN
	 HIcamXPWGHajo/5kttlS2qXKk6v7G2WsWXg9Q3uKzuvDymtZ1zKXyEkCvEDwmdmPprw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=nXvlW6IB;
	arc=none smtp.remote-ip=160.30.148.34
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ED05606A32F;
	Wed,  2 Dec 2026 06:41:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ED05606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=nXvlW6IB
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jfSp14wYVz5BNRx;
	Wed, 02 Dec 2026 14:41:13 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796193673;
	bh=Nk2BotYOcJMCg5b89y5G9XJ4yfq5/EZ7KTqIucs36NU=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=nXvlW6IBsXM9Mk3sZWZ552Q1bxX8LypWAkrNwfXlOQBWDtQv0QoGPoP45gw8gSPf7
	 0a6V8DTXRmvLXSfoP5HohcICHAD7OD18reti1nA4Nw5CrRPU+9L5v6y/NtK981enkQ
	 kG4MdO8W81zRqHVA3uxaXXW4TpYgSld5OQI7XCQ65QJfXqUVYEWRz7WXHJvJ8P0MNc
	 Aemx4TNbUp+mWq3fU4FcTQZlKXB7xHWJJJeL+GHttkSrNhcd+7sE2kHUK6CNIEF88J
	 j7V3Ybm+MFs/oW+rFINH/Sb+faMvwGoXfB+6zJb26R/nzhXV3ewLDU7xGkWmVgHGlC
	 +daLvcmDBh+bw==
Received: from szxlzmapp04.zte.com.cn ([10.5.231.166])
	by mse-fl1.zte.com.cn with SMTP id 6B26f2B0088756;
	Wed, 2 Dec 2026 14:41:02 +0800 (+08)
	(envelope-from lv.yating@zte.com.cn)
Received: from mapi (szxlzmapp03[null])
	by mapi (Zmail) with MAPI id mid16;
	Wed, 2 Dec 2026 14:41:04 +0800 (CST)
X-Zmail-TransId: 2b056b0fbd8071d-81516
X-Mailer: Zmail v1.0
Message-ID: <20261202144104862oYZpnUM23F5vsEV9JvTNb@zte.com.cn>
In-Reply-To: <32cb9e2e-2d26-b219-62b5-d2121b0c3fb3@kernel.org>
References: 20261120145117988UPrFJYA461pgTds3xOCwH@zte.com.cn,20261121115149793vTP8Pscjt_Jn9lz8KG-Lr@zte.com.cn,32cb9e2e-2d26-b219-62b5-d2121b0c3fb3@kernel.org
Date: Wed, 2 Dec 2026 14:41:04 +0800 (CST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <lv.yating@zte.com.cn>
To: <pjw@kernel.org>
Cc: <conor@kernel.org>, <pjw@kernel.org>, <palmer@dabbelt.com>,
        <aou@eecs.berkeley.edu>, <alex@ghiti.fr>, <corbet@lwn.net>,
        <skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
        <linux-riscv@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
        <liu.qingtao2@zte.com.cn>, <he.yilin@zte.com.cn>,
        <ye.zhihao1@zte.com.cn>, <zhang.cheng35@zte.com.cn>,
        <hu.shengming@zte.com.cn>, <linux-doc@vger.kernel.org>
Subject: =?UTF-8?B?UmU6IFtQQVRDSCB2MiAyLzJdIHJpc2N2OiBod3Byb2JlOiBBZGQgTGVhcFJpc2UgdmVuZG9yIGV4dGVuc2lvbj8gZnJhbWV3b3JrIHN1cHBvcnQ=?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6B26f2B0088756
X-TLS: YES
X-ENVELOPE-SENDER: lv.yating@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Wed, 02 Dec 2026 14:41:13 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B0FBD89.000/4jfSp14wYVz5BNRx

On Wed, Dec 02, 2026 at 11:31:00AM +0800, Paul Walmsley wrote:

> On Sat, 21 Nov 2026, lv.yating@zte.com.cn wrote:
> 
> > Thanks for the clear explanation.  I'll drop patch 2 due to lack of
> > real use case for the extension framework.
> > 
> > May I ask whether patch 1 (LEAPRISE_VENDOR_ID) can still be
> > considered on its own? 
> 
> Seems like we might as well wait until something actually uses it?
> 
> 
> - Paul

Thanks, fair point. One last question: could it still be accepted as a 
vendor ID entry in vendorid_list.h, given the JEDEC assignment is 
official and the encoding is verified? If you still prefer to wait for an 
actual user, I'll drop it and resubmit with the consumer.

Best regards,
- Lv Yating
