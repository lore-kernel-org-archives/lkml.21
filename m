Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796358214;
	b=uym1tzzMN9giDkDCv70hlG1mmD7pp8Vq9uG38QPWy4kTbKO5kD5PJ0PFIae+BsK5wbCz
	 cu9B+1uPYPc4WDVuDZlST2swGHFfpBScWHZwBtC18yduATAK2Bl9s5OxjgkaU+9tGMLWl
	 RqRPBcXSJ75lA8GBmNe72pB+nhv8BZ4go3WpLYTPvaCWU53qpFQsNH+8I1z0fTVNC7UAy
	 XIFXVsZnDVcB9TwdizZPxtlptVHpxHgIpVg5b2UgM5n42k+m+vNG52e5FNRZizLdVQce2
	 x56CHyiB4jfDd5GJVQTsVDmmxc+LNRrSihqEesk7Zcd3rhKLzaS0s1KsmWHFPkSTbSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358214;
	h=DMARC-Filter:DKIM-Signature:Date:X-Mailer:To:From:Subject:Message-Id:
	 X-Lms-Return-Path:Received:References:Cc:Mime-Version:X-Original-From:
	 Content-Type:Content-Transfer-Encoding:In-Reply-To;
	bh=w8crNqIRKtvoENmIsPMHyz3Ar6l9h6sDiBjjG5W6cqQ=;
	b=Kp8Ryed6g20Xe8ca/2yjdP7DNXULJSlshOz/FAcMH0NTUcRWQS/N5QdD6rcDnKB+fewO
	 KBaJ1loKTMuoqP1TxIpDTRCVyc2DPleEIWb7666jTswxMSnZ+2oke385UAPQzc51FabtA
	 Zp7IFX50LBfzVtUS0QL2fhxjc2xbhkwwnyK9OkrsrUtrsoG/kx2kSPeNAVysAwWTnBKoY
	 c71Rc0CulX1XRat479X1j4cuIsdtn1QYpI8G3u3lOQ0Y/KNuVdGVZgTtdYVpEJUldQ3UJ
	 z5ROZZoeGwfCxA5e+t9c5KrC64ortFDaMJwrcPRcOoieFaIr2jQ6k72NqQo/hz74ZLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=deepcomputing.io;
	spf=pass smtp.mailfrom=deepcomputing.io;
	dkim=pass header.d=deepcomputing-io.20200927.dkim.feishu.cn header.i=@deepcomputing-io.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=il2v845L;
	arc=none smtp.remote-ip=209.127.231.36
Received: from va-2-36.ptr.blmpb.com (va-2-36.ptr.blmpb.com [209.127.231.36])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAEFE606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 04:23:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAEFE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=deepcomputing.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=deepcomputing.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=deepcomputing-io.20200927.dkim.feishu.cn header.i=@deepcomputing-io.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=il2v845L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=deepcomputing-io.20200927.dkim.feishu.cn; t=1796358209;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=w8crNqIRKtvoENmIsPMHyz3Ar6l9h6sDiBjjG5W6cqQ=;
 b=il2v845LpjUcDHkrJ0fRuXf+IPiNNSjT617KHxl9xcDp1OMU7K81Uy3UhtxA6FeOuCNQBo
 mxTav+ljfEA6VH+iiPYOG2d3ROS3FUVVLCmrJ2ReqvcDtGDuRqXdWCZkPThERgzKtQXgiq
 fSO4HX6Qu5YvUGRHpU5MC+lqObKnDJpCfKIxLeaslo/Xo0NiMkpT7RjO3lUpm55XfDhKvc
 EDsvxFmT6onEBBfnF0+ZKlO+L6rEgCey++/282enUiR1jPUbw7ba+wS8vSbxD2YCK93uhq
 dp0PbwGSwZFCR2DcHfq44/HTZV++ROA+1i4dC6h/KvW1hKRMzwCAS6ALdEo1YQ==
Date: Fri,  4 Dec 2026 12:23:18 +0800
X-Mailer: git-send-email 2.43.0
To: "Troy Mitchell" <troy.mitchell@linux.spacemit.com>
From: "Wang Yang" <yang.wang@deepcomputing.io>
Subject: Re: [PATCH 2/9] dt-bindings: embedded-controller: Add SpacemiT K3 EC window
Message-Id: <20261204042318.2985551-1-yang.wang@deepcomputing.io>
X-Lms-Return-Path: <lba+26b12403f+5fbd50+vger.kernel.org+yang.wang@deepcomputing.io>
Received: from ubuntu.. ([218.17.141.187]) by smtp.feishu.cn with ESMTPS; Fri, 04 Dec 2026 12:23:26 +0800
References: <20261118085742.1817536-1-yang.wang@deepcomputing.io>  <20261118085742.1817536-3-yang.wang@deepcomputing.io>  <DN8EMGRBM0PU.1S1QH1UEKO0O7@linux.spacemit.com>
Cc: "Yixun Lan" <dlan@kernel.org>, "Benson Leung" <bleung@chromium.org>, 
	"Tzung-Bi Shih" <tzungbi@kernel.org>, 
	"Guenter Roeck" <groeck@chromium.org>, "Rob Herring" <robh@kernel.org>, 
	"Krzysztof Kozlowski" <krzk+dt@kernel.org>, 
	"Conor Dooley" <conor+dt@kernel.org>, "Paul Walmsley" <pjw@kernel.org>, 
	"Palmer Dabbelt" <palmer@dabbelt.com>, 
	"Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>, 
	"Sandie Cao" <sandie.cao@deepcomputing.io>, <devicetree@vger.kernel.org>, 
	<chrome-platform@lists.linux.dev>, <linux-riscv@lists.infradead.org>, 
	<spacemit@lists.linux.dev>, <linux-kernel@vger.kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Original-From: Wang Yang <yang.wang@deepcomputing.io>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
In-Reply-To: <DN8EMGRBM0PU.1S1QH1UEKO0O7@linux.spacemit.com>

Hi Troy,



Thank you for catching the binding order and for asking about

savedefconfig. In v2, patch 5 adds the EC binding before patch 6

references it from the controller binding. I also used savedefconfig to

order the five entries in patch 13 and checked that the resulting

.config was byte-identical.



I have posted v2 and would appreciate your review.



https://lore.kernel.org/all/20261204042112.2985112-1-yang.wang@deepcomputing.=

io/



Best regards,

Wang Yang
