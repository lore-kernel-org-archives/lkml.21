Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797905295;
	b=Pdc+t0IrH/rv7irUCy8FgCELjbBw+fac8JoDx0DAEwNzI4lnFztpXBIvITbFnvsXVV2L
	 7zo4p6bLOIVgGokj3RM6X6v057jhZKcYJuMWT7zRq7xt54DIvNO6hIGImhGR3p6NK3+AJ
	 D0g13FsZWLXziEFZYLQ8E8A/4kao6IsgNjLOyMqW67dcQOgrDcUpI105OJyixlUub9sKr
	 w/gTfpfOJ1p3L98hmwQpW+pwZmal/MyfNYyL9Qi7X/En50oFZSWkdXWn7D3fokYDtQ9Nx
	 BYVR+T0HF7lurSfs4f7jKaalDbNnr0V7C3n5Xan9YfLICgttbWuaUcGZSS0LuFIk+bQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797905295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=VWhl3O4E6ng5QiXkQ1ThCmGtZ/TLamKmRdXMRC2JYEM=;
	b=Iym8V2ZGxt6m6AOZSoFmQTl1nxoCGLfOs9Br/BG8zNQkYnjVfoVZfcnc417FnNc/XHR8
	 ud0VpEv9ozjQXdQUqvK7r/hn67nxEDNfkCXYOMYI4Jr1yHsFf9XL1xwy2g+UUz65Z2rbn
	 BOwtsLUaapsCoUewyQZpI0Kem0Y4TxTwFNFpDOMnaz+zjkBPxpIidb5iYR7IJ95OplFFT
	 3nmf9OQ/ejgf7U5tL0ZJJoHYthIQVZ+6wrMNoR2lTbvliadqLQ7Gvxpt7TJLXVj4KS45R
	 fp9KigKOj+kMXnfwpIxzd3Xg7Dbp5q8j1wJiXxLEhFvfnYC209mD2nff/xSu155KF2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xb1Oj9Kj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC64B606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:08:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC64B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xb1Oj9Kj
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so263533c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:08:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797905294; cv=none;
        d=google.com; s=arc-20260327;
        b=hGv0W7TWNT+kvZNGsSHy3E3f2U2+4TnQacIjUTrlLYUF7oJ3w59ZYMtKEqm6kLCN25
         Cvfwz+9/64rFppJ9YeNPyRl46a2X1TcDZxTLXXb4X3VKWdnfh7MpPNHDn5Asol745Xi5
         eldGEPzC2Ry+1jOCD3QN15v3TXUPidXylwBAYqxPsOO+p+aUXd7tb9szJ3BmJ806IiC9
         EGVkiTY12GyQq3J+8h5aOF/qIZes+fc/zyD4DRjwKTxn+AXVPxKbadPbtbJ+nbQfvqk/
         w/Bzkcy69aCRRxHu/uB/vFLGtyU/WDeiEqOgDNNonfrGEtPnDGdgsR2xh5jc2ja4pYuS
         J8eg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=VWhl3O4E6ng5QiXkQ1ThCmGtZ/TLamKmRdXMRC2JYEM=;
        fh=6L2ymujAA4nxDZjpH/l5A1eKScAeaMHEVILNhD2+wEw=;
        b=Fi7oEy4I6GtQdht9tqoq2FQrkFeNGGTpbNgiWXzo7hVIa4AlFaG+KpwsMKPXByBJfV
         6JcatACU9xJkNNTOnAP8Ho4QV6URend04udoTbRQMXmVjBlHnEXydZ+mqI73igSRoiOu
         B+DWKKPZlJtl6yoIneMLyIx+Pd9Eq/WVCabVBTsUhx4XXy9Vg+35MsLR4Udns9iBorY/
         ri5LrTH2sFrAg8ghRuKCmB+LaiQd9UfKzRmMXecJ0eX7vUePEN19Ir0XUABtreN7k5mb
         9BRyCy8FVJWzSK3yCVXkGQlj87e8bN0Jz9EaVKNbm4l5Dje1VEQf1RMBO3wvCY/RZ03K
         2W3g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797905294; x=1798510094; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VWhl3O4E6ng5QiXkQ1ThCmGtZ/TLamKmRdXMRC2JYEM=;
        b=xb1Oj9Kjk6KFuO06REnXhoC2wNbV7ksDHtVimf+mkpLei0B51ytMQOKLwVqN2B737G
         XK9SRH4zAY1Aqaj6Uy2o1M4+7SgZ2G4NXtdNGUypW8w9X5Q4qpA9anFN2W8LTprb8uNR
         JkOfjvLlPPVE4sDOBtWYkCHjYzWQhTAhgjG4AmorA9Ru8pvw6SxxiNxeTSTemviWfo6o
         MRbbCvcAYWaqgCW8fhYO0/GebU9nocS04hSTI8t1RqbJB7nvsDTf/tkwSbvgRPrW+lLi
         nlWfkNav76c8eu4EdHGZmtSBIX0j9TOYW5p3fzeUg6k311ybNkG4EKmQWSbsJ5DGkqOr
         BkYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797905294; x=1798510094;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VWhl3O4E6ng5QiXkQ1ThCmGtZ/TLamKmRdXMRC2JYEM=;
        b=TR0nMRbS4e09y6Ls3xyaDi7H4xf+HK8puEmaFJ/RUVQ3Q5LojG64Mc7ApyfNDNzxr3
         rWeYlTNqF747L9g8lx/AW2swopN7lHdEZhfWCfXo26woPr3FyMaFpKcy1JNLnFZxtrWh
         7/GlOj8pEwkOg1tvIlaspwtRKdfvlim3nnD+gKv54tGbfCrOibhu75bE7IgqNXVeTxVs
         7FkQzhrxJRdxnZW2dxqiVEAwSAsBu7dkbwJ3iOiiFB96vVU7HcemEc3I2oTzFK1ko7nl
         W+AHzpiG/0vRVF2pjO1FwtJT7xdewN3f7MtFQuhgVuaniGMVhugbsDIE/1S++5j3f/20
         wGDw==
X-Forwarded-Encrypted: i=1; AL+hErFUZxhMiByv5lCZSVhTe9eS1jYMO9VR5qW36jNRvGQm8yYo9RQmhR4rBjSLOws6TOsANybVvv/pF7ddWT0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/L1PuVbuJfIUfcJeejbdykQWhrYUGRYikzBOA1R+HtNZx8HO7
	zJBGv7m5xTmy0Pgo8tOwJ1m5lohOCxyvec7Dnd+EpHzLdd/A8T/fMKxE/5sMu6UGnp7zyz7PcoO
	UftbHd5zCgp+I4eBPcFlZXatUqKowjNw=
X-Gm-Gg: AZFdTZcBdGiNo1vKiAM6OSjESLy9FtWOs8JjxCPoX1qrLppAMCMv42i5EZmrgcvvmah
	6dkAiCRCcYP37P2KIiEZFdA297dEOmpETBxbCVtbsHr2j/CCI+uk4cGztHkexs6ijSAAl/w8C0F
	n8emLQlLK4NnZAV/tHzcw3yESTEeka2Tcoc4yJI4GQkPoBHBIVsePw8nSehlqANmkpMUDuN2Pcj
	c9YgOuG6wCJAIaja7H9qGgkatbloUO4v6PukD9UwcwgVHjYWDHPQcYsg07LNoRFtbsPTan861h+
	LsHwCaAn39+aOrNSmBhIrjXHpgBmntibX8w3/Bwqcc9/O2HV4d6rZr1wEovmjCoDYcKsQxMlIEN
	nYpwnraY/Xf4RaaToh7ZovsNlspNLxVN9K/HnF1fGhvDkx7owUQRNboakGw9/TRJAt9MielfwrK
	H79ke5Etku/X4=
X-Received: by 2002:a05:7022:b186:10b0:1a4:4194:fc04 with SMTP id
 a92af1059eb24-1c9b96c9116mr499774c88.28.1797905293932; Mon, 21 Dec 2026
 18:08:13 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 21 Dec 2026 18:08:13 -0800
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
Date: Mon, 21 Dec 2026 18:08:13 -0800
X-Gm-Features: Aa3M54pOgisKo6zkZNZA8v62sRLVSARrlQthDtUGByD_KnIY-sY8SR0hGkzgG-w
Message-ID: <CA+TLk-6xLtn=O2+pTAEgXi4sgYFfnamd0YNdZ4sfHpjO_CgZ6w@mail.gmail.com>
Subject: [PATCH net v3] cxgb4: fix unbounded ETHTOOL_GRXCLSRLALL walk and NULL deref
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
ceec168d03db (ETHTOOL_GRXRINGS moved to get_rx_ring_count()), so this
diff does not apply to v5.15; stable backports will need a rebased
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
