Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798178242;
	b=qj6PyDZ70ClSKGkoEmj2zOhMqtNWoKLAY0SxXFvTltyN8DK6N2C7s9oX2ItvOjiOE3LV
	 zKDksT0en8a6+ErWXpmITWLtT0vH8k6Nb4sm3gOYBjHc4y1IG5UFWZszfH5wGmTLBuaxa
	 pyDnT3j/eFd+Rg+SD0NJsv79N5GYREonQXEJPdvqiIenggPiO59DA8AmEVsg7+Ca2fFXW
	 VuEFU6A/wXE3YRteSmlg2dTF5HHGuLd1F6mrEh/qkFJtPlae69mRPqtF7OuBmJEfllbjN
	 sblPr03YYBEHB+/RoZn/lKhBCmxr2y9FmjbYBH8YSaC7R5EeqowCzzt9HYVPWReiiSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798178242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=3U4NQlneganq83XMq/AAdaG7BjtLHhDLIMx3C1bsTbU=;
	b=V3mcImMduMovANOdXG/WXNVIfJJ9WQOZ9OGuTHvea5ANVEtLbX+655U3fjZGpE/5NBBx
	 lH86wmDPp2bKiyGfK9MhGPexhaTwlyuwA4emE/9CILQiOD6KY5BaQs2SdseFh1QlTiea1
	 a0gcX6VHP2wGotqlrYzzw3yLfzM69zmT8/xa3iCp9I8Cwh1w0f+DSdHcK7GKvd6cMNtm8
	 69PDwQgdDRyw8B2reAv3A6buggmGV/w0erDd5hnhglmbHkyDjvgbKo6OFESY4/Bl8pXX2
	 /OQWxz69cZWHpx3wg/eX2TPNTNZ4M9K+dcVqHhQnl2mssTAk305fbibIfI0J6I2oE7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OXQXCyiu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D31DB606A681
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 05:57:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D31DB606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OXQXCyiu
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1aefd1bf74aso3064938c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 21:57:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798178241; cv=none;
        d=google.com; s=arc-20260327;
        b=NIICHdrFB7Y+1PTpfdi0dc0NzzB7fXnugQ20kODggArzFPSuUHxcCETotYygADGnsq
         NZib2MuIm59jcFJqJIwoo6HsoBJ3OqiLCxJuuBeDY7iSkO6cMo0X7aZw3Jli4VcxLhaL
         hmnQPO9LuUzrYe6I6L2b3gkJH8Ge0dhDIEcFW/EYfFwV1hyA9ciZW2IRrC579brB6YYW
         RCYghiDu3Thwq9ttXsWdjke9+1Wae3FSbpokw5MOcehHDCyxb8KHljI3IbQnW+1c6fsz
         ZzPMKSgDl64OontugQRE94bsN4AaJEvc0ZH22Y443Une10XRZ0YtKyXuTSsHM/rkodlt
         xN4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=3U4NQlneganq83XMq/AAdaG7BjtLHhDLIMx3C1bsTbU=;
        fh=sf8PWJnAuvysiFjzwOecXy820LdARO9lSEqvLIg9Fwk=;
        b=athoyTxdWT0PK/9YRxY+SI4kiX8yXoIolMFXGSaf3g2+pJIK6XFd00USlShZz0CJEY
         Ue2yVyVa2xXsK56y70Vlal2cxzEDlJhVInurwy4Pb/DACK5Mr6XTf99BjTU2zqPx8DxN
         ncwHnbDiBTad0A72xpg/Sy6Dt7sbRIsCF4okENDfN7aHCU8+6DWIvUbL7ZMgZqy5IaCf
         PYyTjNTeuFOdoNzxU3SP71AZuexP7gAB8huzL83eicwOZ8YD/C/JYXiye3k6ZkQTGSl2
         p2gVbjkkEqG9DVO2b+eK1Bq78Ainh97wUorRXzIxNlFBs9+X70jubmxciRb1y20WJcHe
         cFcw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798178241; x=1798783041; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3U4NQlneganq83XMq/AAdaG7BjtLHhDLIMx3C1bsTbU=;
        b=OXQXCyiu0uaqXWD9EAMBr1YhBRTyCR1socWC+u/eALJphlFh1XQir39f/4Ufl5s559
         efVvq++zgdb4jqakMp7JE2XuciD2b5SIVVUXWBflhSxSzCqC6DBify4/Ui9lqJGnzf+7
         3EYNIsY/Qhs8AaHR83MZAKQ4emNzet+UWcM83rw57Qo6kCdGQo2xNeEjBKGt/1PinUcV
         yhjfqii9gx02TuBxGFeNBuVl7wj9Mu1LQt6ghcV1K1I3sQziFnBYRBylCEOC6Hk7bv9b
         q4BVaczdDQxR4KLG+c8kn5q17VWEZu5dVBe1fZIwGY71tK/0ZjuLKeWXLKylMo922QXl
         FA/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798178241; x=1798783041;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3U4NQlneganq83XMq/AAdaG7BjtLHhDLIMx3C1bsTbU=;
        b=rsn9uX3rZC0STLPLFYTa/SD9JBQcznIaIGfveYngHjfDOmVAKbnwXFBxBOINXClo+a
         vQZMJSmu3Ug5CMfkWb2ymiulO34uyqMqeVj6KVjrPF5QSaR27GKCuTmy2bhvIcxcT9MP
         cw76+afT6TRFQ6btx2D7grBlTeSevYC32aJgMvtLs+wIUtiVxRBUogVzMTRAkK44HeKr
         wxZY9MjFX+LKmGDfyvBuuc4jtWyceArC1PINI2iakP4XXnLtfwVy3JXbrWNee4dRm7HS
         EG87G8g3lCDqZf3dA3ubmPsXUNzjUkEypnbad5uSqlvrcB5IWGqY1h0mG29MMY41llve
         Aknw==
X-Forwarded-Encrypted: i=1; AL+hErEDubUuHsiByTbugSlP+3qksfeAMe+iDFZ/6eo3Pbcr5QZ/U+ZfcnxfqrVZlFX2R52IQtTE5vetT5w83aE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpSofl9P0M9+VxWfIgIJHixAJVEeyfM/5VATWd2EkYBhExmGQ4
	DatThHVbb5j+7kJ9BdgJpNEcqTeY4bEosykp0JJ9lqx1GsIxXxJHRnxTynImULGsLNKkLeMmy2g
	HV72+8PZN8iHtf8YFULjLZwdsMM2Yobk=
X-Gm-Gg: AZFdTZf8IKjyma+9WnPqLVQXi6QhqH4S+mjlUniiI1SzuvOFIxccrLNAcomlHAkuSbe
	PV4ntMOm3q1C4DvoqGKk8pwgJ7M5Vf8aw0tCML4vS5k0YHciraSw6SuqzSPu/BXQC3zz+RyEt1G
	0L26vuCH/1fhXJfL/vwsnnpkLVPWOd2XUsBNhPmUUWwaEHfS2kQgnQZ8zZoaVZMXWyYCNAItcQW
	2XLhqlyMgOIHY39yg6NK9fWIMAm+DGdBNbDqJcv36vrEv5wB9drdseJnkcHasnmhGrQ8rMAh6zW
	idGQWT57zkMYHMp8DYG0X7CW7Ou4+X3k6Ezx3raWoZ27YSHdYNuPn50IYxL4S22qUMY5kzhy96C
	BRuycIeQ3rs20yUqZeb7lK66jzdpw+rKKCAO/rkx50UDPwDJRw4igqGR7oxcA53ZqrKNRra8Hys
	WzgArY
X-Received: by 2002:a05:7022:b149:20b0:1c2:a14d:7ea6 with SMTP id
 a92af1059eb24-1c8b5f01f37mr11838593c88.6.1798178240869; Thu, 24 Dec 2026
 21:57:20 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 24 Dec 2026 23:57:19 -0600
From: Hanyang Zhou <justiceupholdyqm@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 23:57:19 -0600
X-Gm-Features: Aa3M54qFEnanqtO8xUPOUas5BLMDZAOWkH3ymf9qy3eFxgMxq3OyWlbTr3QPVkk
Message-ID: <CA+TLk-52J_AFt32wh+11eDmSn3_e4vkfCW=4mAuWiD3OfXF-9g@mail.gmail.com>
Subject: [PATCH net v5] cxgb4: fix unbounded ETHTOOL_GRXCLSRLALL walk and NULL deref
To: netdev@vger.kernel.org
Cc: Potnuri Bharat Teja <bharat@chelsio.com>, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

cxgb4: fix unbounded ETHTOOL_GRXCLSRLALL walk and NULL deref

get_rxnfc() implements ETHTOOL_GRXCLSRLALL by collecting filter
locations until the caller's array is full.  rule_cnt is the array
capacity on entry, not the number of filters installed on the port.

The old loop incremented index unconditionally and ignored every error
from cxgb4_ntuple_get_filter().  Past the end of the filter table the
helper returns -ERANGE, count never grows, and the loop keeps running
with RTNL held.  The command is available to unprivileged users, so a
caller that passes a rule_cnt larger than the port's filter count can
stall the kernel on a cxgb4 port.

adap->ethtool_filters is also dereferenced without a check.  It stays
NULL when init_one() takes the fw_attach_fail path, when tid_init()
fails, or when cxgb4_init_ethtool_filters() fails, while the port
netdevs remain registered.  A plain "ethtool -n ethX" from an
unprivileged user then oopses on ETHTOOL_GRXCLSRLCNT or
ETHTOOL_GRXCLSRLALL.

Walk the filter table once, bounded by nentries.  Skip empty slots
(-ENOENT) and propagate any other error.  Return -EAGAIN up front while
CXGB4_FULL_INIT_DONE is clear, as the set and delete paths already do,
so a device that is going down does not report an empty list as
complete.  Return -EMSGSIZE when the caller's buffer is too small, so a
truncated list is not reported as complete either.  Do not dereference
a filter table that failed to initialize.

Fixes: 27ee29936443 ("cxgb4: add support to fetch ethtool n-tuple filters")
Cc: stable@vger.kernel.org
Signed-off-by: Hanyang Zhou <justiceupholdyqm@gmail.com>

---
v5:
 - resend; no code change.  The v4 copy was line-wrapped at 80 columns
   on the way to the list, the same way as the mv88e6xxx v3 patch, so
   the diff did not apply.  This revision is base64-encoded; I verified
   a self round trip and git apply against the current net-next
   cxgb4_ethtool.c.  Sorry for the noise.

v4:
 - resend; no code change.  v3 could not be parsed because one
   changelog line started with the word "diff", which a patch splitter
   took for the beginning of the patch

v3:
 - return -EAGAIN up front while CXGB4_FULL_INIT_DONE is clear, so a
   device that is going down cannot report an empty list as complete
 - describe the unprivileged NULL pointer dereference in the message
 - correct the testing note; the subject now covers both fixes

v2:
 - propagate errors other than -ENOENT instead of ignoring them
 - return -EMSGSIZE when the caller's buffer is too small
 - align From and Signed-off-by on the sending identity

Correction to the v1 note: the hunk context only exists after
8d90593fd539 (ETHTOOL_GRXFH moved to cxgb4_get_rxfh_fields()) and
ceec168d03db (ETHTOOL_GRXRINGS moved to get_rx_ring_count()), so the
change does not apply to v5.15; stable backports will need a rebased
version.  v3 was checked with patch --dry-run against the
cxgb4_ethtool.c from net at 3caa9b7e43fc (2026-12-14), and was not
built here.  No cxgb4 hardware is available, so the hang and the oops
are verified by code inspection only.

 drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
index c72c0bcd45c80..320f791292534 100644
--- a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
+++ b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
@@ -1801,19 +1801,31 @@

 	switch (info->cmd) {
 	case ETHTOOL_GRXCLSRLCNT:
+		if (!adap->ethtool_filters)
+			return -EOPNOTSUPP;
 		info->rule_cnt =
 		       adap->ethtool_filters->port[pi->port_id].in_use;
 		return 0;
 	case ETHTOOL_GRXCLSRULE:
 		return cxgb4_ntuple_get_filter(dev, info, info->fs.location);
 	case ETHTOOL_GRXCLSRLALL:
+		if (!(adap->flags & CXGB4_FULL_INIT_DONE))
+			return -EAGAIN;
+		if (!adap->ethtool_filters)
+			return -EOPNOTSUPP;
 		info->data = adap->ethtool_filters->nentries;
-		while (count < info->rule_cnt) {
+		if (adap->ethtool_filters->port[pi->port_id].in_use >
+		    info->rule_cnt)
+			return -EMSGSIZE;
+		for (index = 0; index < adap->ethtool_filters->nentries &&
+		     count < info->rule_cnt; index++) {
 			ret = cxgb4_ntuple_get_filter(dev, info, index);
 			if (!ret)
 				rules[count++] = index;
-			index++;
+			else if (ret != -ENOENT)
+				return ret;
 		}
+		info->rule_cnt = count;
 		return 0;
 	}
