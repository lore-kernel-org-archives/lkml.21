Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596748;
	b=DJOw6HRa3gYMJWTqyc1o2HrCnEdLzBboS4BYm9hYL0rBbZSV3m7u+ZQfCZzPxJwgRrPF
	 hY/vSsrVjszA/ei7goRjQ/o49Ks8r4clNgKYXSMJDivJQCOQPhYOQ3cgBMraGh5shP2eN
	 TYJ10ZSR6PykUAEFfE1mGChmb0Qhfn8E0k8jm6T8MYgG7ljgMPG6Sy7F87zUbtz960Olb
	 5tq0lfbjcNvubDPdaQrJssifWTvOWpez5lk2J3jIZXskPplds1n6pbG5Gi22MJLH3Hy4n
	 wYO6azapgcUR/I8uAdvOM5aVanN1evI/sXJlKhKIgijzhHtHnW+MTOlcSM/2jXiVzOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r6vP+LrvSIDgEIYWdbhVG8CACQ84BOYYWSAjsyEIUKM=;
	b=mw7DDobQm0JQxsi5IAlbTdgon1Jath86gR35TAX7VNG+sg3eDASHyan0NzWDYdLuevBG
	 bno1YKdrXPknYJy3bpyVS1yRbCuXM6J6QVImSzVqrVF6MW76pobbsvb2OTcuWLUcRUxc7
	 BK13Byf7aC/Ho6WD3wB2t7mUX8aYwBD60rInH3YdRFHThk2fK919/mbnQkSxI5rozuHBw
	 20rgt2Cxu8E2HatoA4Mlepn+I4kYKnYZ0I2tCj8fsLsYPtZbhKfWtP8W2hC6Vp0/U/MYv
	 wXEpF/zSSZUCpjc2sK+Dt9JRq6f0TxQOUNF7IYKXdQrNbRosyOPJSAs5f58mbRMUmAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=FKiUsq0k;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97F8D60A6F7B
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97F8D60A6F7B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=FKiUsq0k
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so11283225e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596746; x=1798201546; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r6vP+LrvSIDgEIYWdbhVG8CACQ84BOYYWSAjsyEIUKM=;
        b=FKiUsq0kk8bMBu4s36DKd2QyN3pk9REJ9VIdLX0lrYPN3E/xTyrLh0ZsFlgRRVNwFt
         FN6XmGFv9A97GRb1ijha7PRjpHa4QGUrzv/vsss4ubv9pFEyBQDXyiKiLglcdSCBiRy4
         CG/I+9ggznXMY72xrlqw/yx0AnUtiNUBUG7z3kWBMJuTnr+ympC6pgU4ZXNS163G0Gq2
         GnCxQWGJWJdxBq1fb25LLprNTO6yIEEMJ5FIEzukTsUG3ao9/L8BBaTGBvwnBHLStwA6
         /VceYHG4alXwTAu0RWh6XlJvsHg83Eb9/PovXBx8Tk7Z21PY5jnvqTubr1jwDntDNJG+
         5zDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596746; x=1798201546;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r6vP+LrvSIDgEIYWdbhVG8CACQ84BOYYWSAjsyEIUKM=;
        b=YAGnUmUeHMJTEvG90bo6VUxi1uiQ9xuNqkFhHljwlmP40QFovHT/GDZP+snrlTpTju
         nFGdySzNPJ2OMPYhOj5Owtqnp1JBXtVJQAdWmZeXLH2xWofpfz2GveD3jy0Y+MfMyWA2
         SM3ToUmdcZHqR6heU5AeJwHP6Wx+b08yQssAOSBBY6rVrhmP2nRIt1GreSZjTct63dHn
         dLjvSc6Q/w1LCjIUsquaN5ltFzZ/m8AIInGl29Ag9Fx/EtozW7BdmRESlTyTSGl+FxyP
         D7qp4AdMYk2milXgpuzPqUYhfbiuhc/+D5EN3z7/IodWrOahFMVM2RuzzooRUKSDm72R
         wsJg==
X-Forwarded-Encrypted: i=1; AL+hErFof5/buUt8H3kI6oCpzYYqx0McUI6+th37hWbKOBBWuneYONowrLXNdJI0X1I7NR6RyJfTEOLd4sWAzZ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWEiyacWraXF5lujJ8CVWlqWzSiofsiYogWxxnTlahThsJDInn
	JK8JLuUT5QvnICVvuOo2kwdV1UxrZeCT3XeGWRAItxLipnJkoA1CYugV3WRaXR8wrYw=
X-Gm-Gg: AZFdTZe3gMxRGOE+YXpeOH5SlqOJ1XXVWaxbLFJxL6DWjKI7KkN4Kq+Zsow0LaqQml9
	ecRNgeebMjIAaAP0My6ZTDqXltgUBsuLGV6odBk1AlL5d1voUsGbHR409SYZ1KrTrUkWlYwyHEd
	u40uFC/UcOXLd1LdYPlJo4XSHhuPFTnFIbKp4jVpnf+rg8Cndc5D3Vd+fE3EtwcXA83NLc+ox1Y
	jg2+bU/gg0lF/juwNvccHlGt5JDlQExahxb5hFXUnJQpiL5MLcNVmnpyIZ4YSoy570AAA+otx7Z
	rrOPPeG/x0GMz09lCkMsQRMGpcF2aoF5iCIngK6KNnBQQZWPpqZuVUpqBKSSiJqLPrpccJc31iR
	7c2D15v2xBCSx0AHBPR92O6W2oWJZIpmViQd1IcXYH+91y/IPJKjRxw1w8zSkxQaLinpBMF78vR
	ZJscAK/qRCsW/5JXplkm7xlF9I5MGlvV/TC5CxUHJ7Eg1uhmE4cS37yJMTy2Lc4stCh7fudm0OW
	wJ2YxU4+7+M2jj0ZwAy6hbEIEs4omg1ngFA4Oq8hJDK7yxPx4UHSEWiGMteI164xhZFFEKS5/wb
	jzQ9QLZ2+Kk0mH0x2nBhl3kjHKkdnf836sI/jzH/9UjfTZY3yHUd7oHw4izjXlVz94CWCeYhAHV
	XRGP7BR1QvQjbw4QJL53PvvbyFTmnMr+baKa75mKZiRGrpfw6NTM=
X-Received: by 2002:a05:600c:3107:b0:4bd:971f:b858 with SMTP id 5b1f17b1804b1-4bd9e0dd1a2mr94076515e9.26.1797596745995;
        Fri, 18 Dec 2026 04:25:45 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:45 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 17/51] ceph: don't replay aborted requests
Date: Fri, 18 Dec 2026 13:24:51 +0100
Message-ID: <20261218122526.3429257-18-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218122526.3429257-1-max.kellermann@ionos.com>
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When an MDS reconnects, replay_unsafe_requests() also resends the
requests that were sent but got no reply, and rebuilds their messages.
An aborted request may be among them, whose caller has already
returned and released the parent directory lock.  With
CEPH_MDS_R_PARENT_LOCKED still set, build_dentry_path() and
ceph_encode_dentry_release() then use the dentry name without that
lock, and a concurrent rename may change or free it.

Unregister aborted requests instead, as __do_request() does.

Fixes: 3de22be67713 ("ceph: re-send requests when MDS enters reconnecting stage")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 1e8d8a8c7afb..a8cc14dd1033 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4919,6 +4919,11 @@ static void replay_unsafe_requests(struct ceph_mds_client *mdsc,
 			continue;
 		if (req->r_session->s_mds != session->s_mds)
 			continue;
+		/* its caller may no longer lock the names in the message */
+		if (test_bit(CEPH_MDS_R_ABORTED, &req->r_req_flags)) {
+			__unregister_request(mdsc, req);
+			continue;
+		}
 
 		ceph_mdsc_release_dir_caps_async(req);
 
-- 
2.53.0

