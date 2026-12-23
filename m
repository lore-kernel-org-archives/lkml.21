Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798022042;
	b=szuIn1pqM4Jz5XXiO/Xim+IOKqobWMqiS469ov6aN2VqvPfL/zw0dBTzJIksfnZ8ihXh
	 V9S38Ih47uHsenTVIQXok+/FSOkiywXUFhvCIxibTyC+nU0x5AX5zXZzoVcXG8ZoHrI/o
	 NFbqlk3YR8eaisP84XNyB9LVGF09hiasDcNDkp7iY+D1LNyfWQdqIjEwJDethUoDeu8Ou
	 uatt91TWDERf6YW4YvT4ZtmfqVzlw+neCCHDi5Ooi3pIZvQ9USUWQQQl58fi3llj4qryy
	 xjzszkmFxsW9uXlBl2Z9EtL9jOmG0Ryc5dwLF8CrUYVr20ntNsOAkHAWisFVwlWpS8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=NteW27HrEeZRk/wtTgnJVlFNg7SRxJNdynPwzFWM9nA=;
	b=yDVN6tMMXOHoggSyKv7y5Owhg+hA7YTBAIU8QA8KTka0QwurdONvvUYAilny4GaN20LP
	 SN/toA1VdZRTFA4j2y0diIvJrYblfXmB5onMqqTw6ka65pCYjTz6MkUkxNTvcV/YONr8+
	 +E3HAP7O0RDqHPgSKoFdnPD6JL1DZBGE4LgrdoKddGjyOC6xIRq5CoIrUd16tWenH3NwQ
	 1ndnNVBUEcyON+ikQKOovX6yp5di2KY6gYSfwc6hPt5d7Jytumo7p+UCU0g9k6vEnvoOD
	 Gkcf535s1MgBm7/5ApE5Vr2weqZ+/lDfgtvKsR4vTiUXEdzmh2GcguYfAK/Z3M2FoPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GRpk8CGT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F7C1606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 10:34:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F7C1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GRpk8CGT
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b546061d58so3714441c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 02:34:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798022041; cv=none;
        d=google.com; s=arc-20260327;
        b=SqWuR85g0HPbSz7sO693GgIyvaDYdzCyuoGhr4IhPJtUaZJ+NmI/0zPwrGGgoHvgz2
         oc2woOHZ4j8Lqh7Tqx2HyM3ce7hDR3AUCGRlyjPGynv7OWa0/rkWU0vBGepUrhJVmURq
         x3ofmmYHw0SUDDDLyCpSWXwnVFul4Gu35gRTT3O2/0UKopOAM3JosLcyDUlQqxUYcssZ
         FIaP6Czsh56fYA4CcaEFirjIKXiUuRQU7GDTqH5EAbN4PfnOXwIuF8Z2FjFXyXI5/vnk
         rhKoeqPhrWNtsUOuiysAPkM1j1gAquPRMO0vyKs+s+AEqKrGWgThlDDRykoDIQ/EFvRU
         raRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=NteW27HrEeZRk/wtTgnJVlFNg7SRxJNdynPwzFWM9nA=;
        fh=+1BjRsPgMwUH27zS4Qr7YIsytFkzkp9pBCiy9JkxgUw=;
        b=Ekp4QBuC/O5mEEsDg0JjvNfsz2v5+UDPha0PuJerYgEihUnlndvkeNb9q4kmQYjR7B
         iMu/dyikvVJF0DjxrPQlB03Mv5kJw+kee/O+P381oQhc4H155qdZhFX/pLe7kmUgL65E
         FF+26mPOfwGMiqlfliicKYm6rD9RH3ud4P7SUNQ1TvIcceMoiHcSRsiwKw6mgNw41API
         qDrAWh0C2tjhKDVzTBHdV9mLxODFla3cXjrvJAH9UTyE7VgAQ2KezFsd7QHi9qXwRMFC
         lU74isvb05ygzCU54Yc/ccpFyaJv+eGA0gLfhb6tWihSkoLdqvKsi6niMFFAvlQ/7KFO
         swdg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798022041; x=1798626841; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NteW27HrEeZRk/wtTgnJVlFNg7SRxJNdynPwzFWM9nA=;
        b=GRpk8CGT7ITqghcMW7xgjRy6pU2FhxLCX1XMBnv1XpaFvjs/PvKrgLx21a+AXroUpp
         zMV3tJ+/n4HdJnls4PaClrFrX1f8pfO1Vyui/zwH0ngw7mQGnJqc0nT2TF9DfZapKcA/
         hU1z5lGRdw1sbmjdYQJQRNAbzM6D47TrayKdxKvu8VXrUXovFRC/+O//epXRoxd8dIsw
         QEw1Pe6Le5ejNHw9JQX66CZJsEFrpU7Wvt+rRu0XcDEtxsL/3poa658+ju5/llzX38wr
         iNxf+cvix88zmwhgdoQvejxUx5C4nkWfHiNHczjuDreKQTIcdXjihiIjjrA/Wq8WjfhW
         LjNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798022041; x=1798626841;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NteW27HrEeZRk/wtTgnJVlFNg7SRxJNdynPwzFWM9nA=;
        b=UdZTpJW8tr8nScmYy1svE4ubPpgyT7f7n8lPiQB8rGpf0+6Az5JWZtRQTefPIUlvHG
         ha2cr2nmC3XswjNBUTkftZ6GYdO9fk0qiLQhMpR8ZVWrcBwRfEQ9BH3Q5QHGdl1R9F5a
         vxA0Xd07zLEM5vK28g1uldAucwe4iIIjV91OygBoZCLFR0budxipYsDrFSS4ZawANX5F
         hHoPfAQPadFy+SUAzkr0Bmt5yVdYifRJAQtkpcrul/REu0OqOTtQ49KLB2alwcSmpF5u
         TbBBdpp7KpwRxN8qXkLTS1TOEP6Kx+WoRWd44CwL7g6HON68wI/cJmBS9C20pYmQ4uHS
         59ew==
X-Forwarded-Encrypted: i=1; AL+hErH6lwesz4D/MkKkGIJjIx50qtF2C6DuDHDLt5BBofj14iGaGgcmbzvrfFeokaxNagQZpy7Z9b+Exc85iSA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4MaWnoGq1yokXJehh+6lQaNqi5UoFV5g00VhA8CxqNh5+q3o+
	fnGNuvfV9yGPLhkGy5DNufTRD7ch8FdplT6+HyRICo3DHCcrf5iKXhdOrDsA0Y0vkqe7f3XSIE4
	ga/7obb97GyyZByJHwc+EEVcrAI5MPFNJB0/qGCs=
X-Gm-Gg: AZFdTZeHxVF0NPLye2VGdxCQVhWihirEwicgpoDBQ7MQhBoqUKQFiQ+WRagD1Zc/BSi
	91YO88GsjTBTf8Cxg0y5MnC/sBgv3RW3w0k0N5FD7x47wr2rNC3IrKaRQVoA2J0UGyAHsa3T6I7
	LBcmgN968Oo1SOCsSWOgNSDIR7mQ08RS31ky+vS8bOTWYG3f6ZbZ5oq0/20vp80ydz5CQmx1Vzu
	Xr9tiube1rYBvDhaxUFbmktKbWZ3iMTxJxufDb2D+SHvoSSifwV0SaW7s28JETscSMA8qbUQo7B
	yNhyQQWrNxr3jOR+8YWljtVy8qTdPXVkLZN82vsUpWNY3p0yDPq66TSy/SpGV1sEc7mzuyGoC/k
	r2fWDp1VjxGRcBKQNXECshf99LV+HzyreQOl5H4KVRrYV0MPxssWdsUwXj90/56BafPO4kb3zh0
	BJSlmO2Bh5GCBW694wvHwA++aKng==
X-Received: by 2002:a05:701a:cc81:20b0:1b6:1ed4:a11 with SMTP id
 a92af1059eb24-1c9b94db820mr4544483c88.28.1798022041110; Wed, 23 Dec 2026
 02:34:01 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 23 Dec 2026 04:34:00 -0600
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
Date: Wed, 23 Dec 2026 04:34:00 -0600
X-Gm-Features: Aa3M54plsVQd93UBdPCEcRrAQdATgtrwFAzmzADvdB-fZMTeWpHYM9j3IoJLySI
Message-ID: <CA+TLk-7m307apoFun8-3W6y0zs=wkstf5fSDLymD_JR6rm7pjQ@mail.gmail.com>
Subject: [PATCH net v4] cxgb4: fix unbounded ETHTOOL_GRXCLSRLALL walk and NULL deref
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
