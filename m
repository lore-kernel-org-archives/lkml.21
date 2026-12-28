Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482302;
	b=vI1+Mcm2j6MC3ULSzCwJX8fYqdDODV/Qp6wEUj8W2cqYLC7V7jBE9KiwqYvGIjnSL+7T
	 SFgw9HH869PWi0kdNN70iim7sGr+bLLbsSuXC5DKMeJejp7fq1l2n9SS8ULY9iljmW1FZ
	 Q41LirdiPJ5frxQJxT4uDNZRU4s3U9Xvfd9ErLLTqDVC/T2lodZnN/G/O4MpkDxyUz+0r
	 iVHH0T11rKEOWWwtFpAgTk1H+urJ2J/nfxRLm+ktf+fMldvmAyz0y7crt3t6QszNqwkXu
	 xr4QMjAMvKwmT0vTABfMlMVcfL02T2WokDHj7YOJgPVYwXTj9DzTOzUPUnOCfGB+xyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482302;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Spam-Status:X-Spam-Checker-Version;
	bh=RBASF85VTxAOsE3PAg5Hnv6LXvTE2D5+3K02lvDdW0E=;
	b=llTKS8CjzmW9NtUT0e+QbU/A0MQUfmwc5Rb4und7Q+7yXwFCmHg5t7xhSPo9WEowIXbK
	 z/RsWfATPn0KogVrb+hCcQQxCbaPzhCCO+Nrx3lOzAfTtm3jD1yAZOJFSe4+S5OOBGndG
	 B+jD4NPyhuSM2FL/C4y+HNSG5KYSO5FxoNSMgrfXgCoGMaaH2TMJ00KIl+qrgz7T6vEVd
	 giIZPrTpspEMW55zswVkEQXjnCEh4xQAoQMlwSrlfXhnuIoa1tr/h8e+bALlxDgcg3oFo
	 swwcQPQmODatuiuFxf1NE4F5O8Gb6ZVUsbi+ZmtTaebZybpELIcytpg2JjVVKybdmwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=SjQboMuH;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D9AA1606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 18:25:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9AA1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=SjQboMuH
Received: from linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net (linux.microsoft.com [13.77.154.182])
	by linux.microsoft.com (Postfix) with ESMTPSA id 72AE920B7166;
	Mon, 28 Dec 2026 10:24:57 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 72AE920B7166
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798482297;
	bh=RBASF85VTxAOsE3PAg5Hnv6LXvTE2D5+3K02lvDdW0E=;
	h=From:To:Cc:Subject:Date:From;
	b=SjQboMuHO9KqQcV7KNzCGEQPoR87GDPVsn8Ki0h5KelXfejuiQ8gLiQ6cbGAnfKrl
	 9Upho6BXV/GCcAGb9gPAZdKbyMjaDOPIJUZXg0+ZZ7wAPJ+ypTefTJ5+UWjfwJAyzE
	 mJDm2ts/dBMed60Rdpqy6q8DfoTIjtuovTG5IYVE=
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
To: ptsm@linux.microsoft.com,
	nipun.gupta@amd.com,
	nikhil.agarwal@amd.com,
	linux-kernel@vger.kernel.org
Cc: ssengar@linux.microsoft.com,
	tgopinath@linux.microsoft.com,
	srivatsa@csail.mit.edu
Subject: [PATCH] cdx: skip disabled device tree nodes during bus rescan
Date: Mon, 28 Dec 2026 10:24:57 -0800
Message-ID: <20261228182457.1168797-1-ptsm@linux.microsoft.com>
X-Mailer: git-send-email 2.43.7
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

The CDX bus rescan needs an enabled controller to work. Iterating over
the Device Tree nodes by compatible string also visits disabled nodes,
which fails with -EINVAL and stops the rescan of any enabled CDX nodes
after it.

Skip disabled nodes so only enabled controllers are rescanned.

Signed-off-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
---
 drivers/cdx/cdx.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/cdx/cdx.c b/drivers/cdx/cdx.c
index a118a89a7779..2f32004e4d07 100644
--- a/drivers/cdx/cdx.c
+++ b/drivers/cdx/cdx.c
@@ -592,6 +592,9 @@ static ssize_t rescan_store(const struct bus_type *bus,
 
 	/* Rescan all the devices */
 	for_each_compatible_node_scoped(np, NULL, compat_node_name) {
+		if (!of_device_is_available(np))
+			continue;
+
 		pd = of_find_device_by_node(np);
 		if (!pd)
 			return -EINVAL;
-- 
2.49.0

