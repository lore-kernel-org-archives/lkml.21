Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028339;
	b=dCwrd6sKOVNI7J67x1/m0/kcOQrIiODSJJvyTeOI/UnkR8Dr2klI6v7vYtI7t8ECKdL4
	 g7sKR/rggvdkyhywZvKsySVsRel9fNv4x4BiuykO+HQlnz2xNZonAqwhnCsCeqavFwFd/
	 RrDH/W5rRvyXfFH+iAENtxoY8jSYlq9H5VUJMrFjoJMEpUXbvb1VypDz3gdRG1q/TB0Hh
	 q/j9nqTyTTedXFzn/GANQmyyQeVAdugjyLWuup0tboGI/oF1yiHHBeeRTlerZsru7CevN
	 dCyl/AJOYD+dEQIN0LMtEk1n1lvAj5PQcAgjl+bGqmPeQQrcOMzHfraDti6lb15tRFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=3Ae5f0t8Gy2zdfLnj/z59es4QgHNEMmZ0hdOFfDUzGs=;
	b=AZC56ufxdqWdDcMdpRSSVAh35Wv6ZJOGgsdMAxOZdCeDHqGNG41PbQXAWiaJp64UNu2V
	 Jn7c5I2O26kP58kLK3B1E3+CR+92zHuk4M6mleR/G1L8iw5QmvuhKblH5BlAyk97sEWoX
	 mEGivc7oxdwuYNS5rjBsi+HsbOZCp0IPmx+33uJ+CSltDequtHAmC9m6uUB2O+seWxIKe
	 toAvo+Yu1ScBIQ1cora7NxzJAnUTlvA/i1jd1SkolA5D0ZWYPQImVPodro7Z7hYiSGhwE
	 36XJqTpdrgDLc8FgOjbt4ALgYFMnFTx2ONMueYB3Jxv3XOyXlxlJJ9pe2hnZ5y2+EYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LkWwYM25;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3A24606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:18:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3A24606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LkWwYM25
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387486ad5abso3182871eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:18:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798028338; x=1798633138; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Ae5f0t8Gy2zdfLnj/z59es4QgHNEMmZ0hdOFfDUzGs=;
        b=LkWwYM25Tk2wc823CbUTdvYM5BqeddfQ3WAc74F3JQcX4EU7MxCKDTmaR1i+feHHLQ
         ByW2Er7EzD50bTx3j5nnR0I/xRZ6XY1mlvOS8JdzuboivSsbn5DLbto82ovQw9P83T47
         8Mb9QdrE++m7PhIsnTaPedCSK+2QiNi94dis3bbgH8kMQxjpi9EZy/YFtIyV9hNsdjLR
         TfgTqJroazVDxdQ8b1U2R/jD8fK/f9a0cMPhf7wpNsI+rUZndM7N5sZgfn6ZB7EApthX
         KOA6TcRJNSNq5lAYWtH5G9n03uK1m5z+Hf+ojKsjvxLEkPoa20BXHUkMyL4+jnxQ4+Nz
         LeGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028338; x=1798633138;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3Ae5f0t8Gy2zdfLnj/z59es4QgHNEMmZ0hdOFfDUzGs=;
        b=R6xWTIZT4ue76DpSmYobH43HU4hWI71X4DmXBOwjHhMNtetI7Cks9TKh0bucB/bRgg
         XwLLip+BwaWi26g7PkWg3pfOKXorHpFbuHGh5p0VaL3Sx34povnGjgF341jCVf1Ga9Jl
         x/NzSV7d+M2AD7q/rt6z8wZXCj16erEKGpYr2H1fOrsUMIN4ipz9KjM+mtPSjos/4ZNr
         20ayvDCOSjpk19TX9n5Li/kcxpIdZTpPe3sySFK8lb55vYubNZ6TW+tetEhtMzDLi1RL
         d4gyj0LOKSlQQIdx+9+cvAOX+Z3KN9Jml3s9l1UyLmNxFJc+pllDRKhUqHwkwtnNNR+p
         M1KA==
X-Forwarded-Encrypted: i=1; AL+hErGsSLBOnSy6YHwhtZbfSULdKHholYOfz9Oz3zLL6v5iCnEkt4yNloUOxf7CUvZBPf9QSNPjv28aYGAG74k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzySOw28j/4ATIioVlVqnCkYltxOZirH9MqRtvlJXLHHeKM34Q
	cnoKA7FR6eDUzONmxlP5QdbEpkx9InVLB3GIKiiwCxS0z8d8rkiv3iec
X-Gm-Gg: AZFdTZegJJm3obZj/QZWSGhyGQN9JErJ8jaSjh7d/Kx0exZ8/GgmieSZm5cr9WeRuBe
	MsRmzhFipUFvTmeqe8rNQevkQD8v6AzGMO2S9fucOC+JLla+pvjKg+wlh5sbCt7lRHBg4H7M1m2
	IhC9rHR3OGx6wL0uFvYjbPAxgeZTn+2DtouUNNOHaHs/SZNPDIbP3N7+58+LsRnNjjpULBD6+gv
	ZhkEDKX8j/Xa+nMnZtZVOkp7IN5uyhyf5/bt5TT3jN8xIaUtDrZVG/3PXdEflx+SkkrMSWzg1XG
	eYp/8hUBc3LGV36OjKmFro0e6yPOWcAZsJINq7KUHTJUqwa7/+YQdCmA5o/CLF4fCSBw/AMYuGt
	eD/m8EWTHGHsLC+R2qI3/H+USq/1vPbLyd0ZGkssSVXjVXUx3TaEDw/j03BgdBKGIAFKXrJqkrQ
	BEVPqhPGscKBSNhnRuWwXI22m/HfXjDmrdGNVuFM5bIvB9TEyDFt5LO4DbPQn8te0ZTrZogFLH6
	EpasmRg391wAoA+mYm77lPMP+Hm/4FDDK0w3dlxzk4VUXIO0p3wgutFAhCQAtFvm4TaPgO2nAbI
	v9YdMTl4XbBQiBC5Pyj8CNHv94CVZPcorJHuAtwB1yOuXwDlwZWXeCHgbnAdxA==
X-Received: by 2002:a05:7300:3210:b0:386:1e2e:ce0a with SMTP id 5a478bee46e88-38b2787ba02mr7643397eec.27.1798028337604;
        Wed, 23 Dec 2026 04:18:57 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm3997656eec.28.2026.12.23.04.18.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:18:57 -0800 (PST)
Subject: [PATCH v2] usb: cdns3: fix the wrong mult value for HS isoc
From: Alex Guo <alexguo1023@gmail.com>
To: Peter Chen <peter.chen@kernel.org>, Pawel Laszczak <pawell@cadence.com>,
 Roger Quadros <rogerq@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Frank Li <Frank.Li@nxp.com>, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 12:18:53 +0000
Message-ID: <179802833309.3379348.2153664168952474357@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

cdns3_gadget_match_ep() takes the mult of a high-bandwidth endpoint from
USB_EP_MAXP_MULT(usb_endpoint_maxp(desc)). usb_endpoint_maxp() only
returns bits 10:0 of wMaxPacketSize, so bits 12:11 are already masked
off and priv_ep->mult is always 0 unless a SuperSpeed companion
descriptor is passed.

This matters when a function autoconfigures an isochronous endpoint with
a high-speed descriptor, e.g. f_uvc on a controller limited to high-speed
with the "maximum-speed" property. cdns3_ep_config() then programs
EP_CFG_MULT(0) and reserves on-chip buffering for one packet only, and
cdns3_gadget_check_config() underestimates the memory needed.

Use usb_endpoint_maxp_mult() for isochronous endpoints, limited to
EP_CFG_MULT_MAX because the descriptor can hold the reserved value 3.
Keep mult at 0 for the other endpoint types: cdns3_ep_config() uses a
fixed packet size of 512 for them at high speed and does not size their
buffers by mult.

Fixes: 92f02efa1d86 ("usb: cdns3: fix iso transfer error when mult is not zero")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v2:
    - Only take mult from the descriptor for isochronous endpoints; interrupt
      endpoints would also need changes in cdns3_ep_config() (Sashiko review).
    - Limit mult to EP_CFG_MULT_MAX (Sashiko review).
    - v1: https://lore.kernel.org/r/179801393049.3166790.11491250095247763023@gmail.com
    
    Similar fixes:
    - e9ab75f26eb9 usb: cdnsp: fix the wrong mult value for HS isoc or intr
    - eeb0cfb6b2b6 usb: gadget: tegra-xudc: fix the wrong mult value for HS isoc or intr
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/usb/cdns3/cdns3-gadget.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/cdns3/cdns3-gadget.c b/drivers/usb/cdns3/cdns3-gadget.c
index 380c4fde8298..a0e3be02f8dc 100644
--- a/drivers/usb/cdns3/cdns3-gadget.c
+++ b/drivers/usb/cdns3/cdns3-gadget.c
@@ -2291,7 +2291,10 @@ usb_ep *cdns3_gadget_match_ep(struct usb_gadget *gadget,
 	priv_ep->flags |= EP_CLAIMED;
 	priv_ep->interval = desc->bInterval ? BIT(desc->bInterval - 1) : 0;
 	priv_ep->wMaxPacketSize =  usb_endpoint_maxp(desc);
-	priv_ep->mult = USB_EP_MAXP_MULT(priv_ep->wMaxPacketSize);
+	priv_ep->mult = 0;
+	if (priv_ep->type == USB_ENDPOINT_XFER_ISOC)
+		priv_ep->mult = min(usb_endpoint_maxp_mult(desc) - 1,
+				    EP_CFG_MULT_MAX);
 	priv_ep->wMaxPacketSize &= USB_ENDPOINT_MAXP_MASK;
 	if (priv_ep->type == USB_ENDPOINT_XFER_ISOC && comp_desc) {
 		priv_ep->mult =  USB_SS_MULT(comp_desc->bmAttributes) - 1;
-- 
2.43.0

