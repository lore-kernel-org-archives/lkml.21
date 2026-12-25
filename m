Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798222978;
	b=2elSGd0gOvvUCezFYXeTYBBRvUGErzup0Rs09cYnM9SkSBxdZil/WMETc62ZxGFhGN+e
	 CXIpjLdAY9iA8mekr0swavz72+YOM2mEgeRE6XeWp/Pxz5412z78Z2diFJCkpx4wMjPjR
	 TqTzV+za2fTQevCxcJE+eI0hmPQXMmtZIE1dpmk1wG4d6TW/gxP1lHRQhiO65fFsCQhPo
	 nXGRdE5A7ubakmeQL4zpmNQPYWdEUZYhjNSaRsY25dnBYpgRDyUE/jobRINPyzwM049Fl
	 Go2JenoQJITBvLoB9ThatnLBhCEn3QsAotsQgFxnhEhG2brn/7piFftHJ6SEciSXEhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798222978;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=oMJ4PkwGmAwgldV3fGxX9Js6BHvMpEt/8S5WOQ6HQJA=;
	b=n+Hv5esZQRD7eAMK6MSmD8HHP5dME7fHBq2Ct0dxwOqjDWMyAof9xc4cOa9l2cqEMWBk
	 CKpyumpe3n1BQYDGXNhWz4U7CMw7qMycmodfuu+sUY3Bn/q5x8/wVUVvWCAWb/mTiOGOK
	 qzWJSMLSeXEd9EfjYoMKM535TDJOrZhQdR2YfuQ8gvt3OdlojLUyYghXnw0hpSYZFIgn6
	 NgMYLnB1hTZ69cd0K3RUZ6q+c7UpL/LysYg4ltqFM0otuW/TwhcbeQEh3H5hEG9DlVC1P
	 0I3ofnkgAId0TvlYlk5Fgmd0kCdOmpPM1XmlFQkqiyF5WVQCm9Halz+KL9rF0qpdZBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lC5tLgQF;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1769606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 18:22:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1769606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lC5tLgQF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798222977; x=1829758977;
  h=date:from:to:cc:subject:message-id;
  bh=J3LBd4QeNPcO9fKD9JUTAx/J0csBK/WlDBHQvgECp9o=;
  b=lC5tLgQFUzGskgBzMfuTXKmsRgj4aUnN9aMdbB0dXqgv2ZWIovCVgGcc
   hJDf2IRf/Kw/1hgxyof0iqCvPwktAwaNfwPkDvEDIYlBJFmOWoMCjYbH5
   OeBxobaQDFnjwVh/EEakWu66CpCqkbMZlrUDqKO9UH4IuOL/gNjfJFIA4
   PPOlRlYnPrTrFtbGbfJp+pOQLp+CMdcc80njM0s5gJkWWkPzoP5lRsAQQ
   EBWNeRAhgYgCeTQtCBQeVogpTgdwyX9HHgKNlYHTCkV+1MPwHf0dpmOli
   gk8nDy/avru2tcT+I9sphYfETODwwkqzylBs2WsSPtTP8/zZP04WIaq7t
   Q==;
X-CSE-ConnectionGUID: RCgqRqlQQFyFY6LKmHiQyQ==
X-CSE-MsgGUID: ry7wWRFfQi+V4CNbtpiB+A==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="1130929"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="1130929"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 10:22:57 -0800
X-CSE-ConnectionGUID: UpGVJPAJQ0+pGn/lsrmudw==
X-CSE-MsgGUID: ToBZYNe5RDuteW5L+kTCLQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="19471661"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 25 Dec 2026 10:22:54 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xh9wK-000000002Y9-1K57;
	Fri, 25 Dec 2026 18:22:52 +0000
Date: Fri, 25 Dec 2026 19:22:47 +0100
From: kernel test robot <lkp@intel.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: fs/smb/server/smb2pdu.c:1911:7-42: opportunity for
 str_enabled_disabled(conn -> rdma_transform_ids & BIT (
 SMB2_RDMA_TRANSFORM_ENCRYPTION ))
Message-ID: <20261225191239.hXnE786d-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   a79543c10b2022bbe6bc557a4c2f945f3b959e9e
commit: f7157d148d05a800a9a24028266f8f821f8b2b98 ksmbd: make RDMA encryption diagnostics conditional
date:   4 months ago
config: i386-randconfig-2102-20261225 (https://download.01.org/0day-ci/archive/20261225/20261225191239.hXnE786d-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: f7157d148d05 ("ksmbd: make RDMA encryption diagnostics conditional")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225191239.hXnE786d-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> fs/smb/server/smb2pdu.c:1911:7-42: opportunity for str_enabled_disabled(conn -> rdma_transform_ids & BIT ( SMB2_RDMA_TRANSFORM_ENCRYPTION ))

vim +1911 fs/smb/server/smb2pdu.c

  1816	
  1817	/**
  1818	 * smb2_handle_negotiate() - handler for smb2 negotiate command
  1819	 * @work:	smb work containing smb request buffer
  1820	 *
  1821	 * The caller holds conn->srv_mutex.
  1822	 *
  1823	 * Return:      0
  1824	 */
  1825	int smb2_handle_negotiate(struct ksmbd_work *work)
  1826	{
  1827		struct ksmbd_conn *conn = work->conn;
  1828		struct smb2_negotiate_req *req = smb_get_msg(work->request_buf);
  1829		struct smb2_negotiate_rsp *rsp = smb_get_msg(work->response_buf);
  1830		int rc = 0;
  1831		unsigned int smb2_buf_len, smb2_neg_size, neg_ctxt_len = 0;
  1832		__le32 status;
  1833	
  1834		ksmbd_debug(SMB, "Received negotiate request\n");
  1835		conn->need_neg = false;
  1836		smb2_buf_len = get_rfc1002_len(work->request_buf);
  1837		smb2_neg_size = offsetof(struct smb2_negotiate_req, Dialects);
  1838		if (smb2_neg_size > smb2_buf_len) {
  1839			rsp->hdr.Status = STATUS_INVALID_PARAMETER;
  1840			rc = -EINVAL;
  1841			goto err_out;
  1842		}
  1843	
  1844		if (req->DialectCount == 0) {
  1845			pr_err("malformed packet\n");
  1846			rsp->hdr.Status = STATUS_INVALID_PARAMETER;
  1847			rc = -EINVAL;
  1848			goto err_out;
  1849		}
  1850	
  1851		if (conn->dialect == SMB311_PROT_ID) {
  1852			unsigned int nego_ctxt_off = le32_to_cpu(req->NegotiateContextOffset);
  1853	
  1854			if (smb2_buf_len < nego_ctxt_off) {
  1855				rsp->hdr.Status = STATUS_INVALID_PARAMETER;
  1856				rc = -EINVAL;
  1857				goto err_out;
  1858			}
  1859	
  1860			if (smb2_neg_size > nego_ctxt_off) {
  1861				rsp->hdr.Status = STATUS_INVALID_PARAMETER;
  1862				rc = -EINVAL;
  1863				goto err_out;
  1864			}
  1865	
  1866			if (smb2_neg_size + le16_to_cpu(req->DialectCount) * sizeof(__le16) >
  1867			    nego_ctxt_off) {
  1868				rsp->hdr.Status = STATUS_INVALID_PARAMETER;
  1869				rc = -EINVAL;
  1870				goto err_out;
  1871			}
  1872		} else {
  1873			if (smb2_neg_size + le16_to_cpu(req->DialectCount) * sizeof(__le16) >
  1874			    smb2_buf_len) {
  1875				rsp->hdr.Status = STATUS_INVALID_PARAMETER;
  1876				rc = -EINVAL;
  1877				goto err_out;
  1878			}
  1879		}
  1880	
  1881		conn->cli_cap = le32_to_cpu(req->Capabilities);
  1882		switch (conn->dialect) {
  1883		case SMB311_PROT_ID:
  1884			conn->preauth_info =
  1885				kzalloc_obj(struct preauth_integrity_info,
  1886					    KSMBD_DEFAULT_GFP);
  1887			if (!conn->preauth_info) {
  1888				rc = -ENOMEM;
  1889				rsp->hdr.Status = STATUS_INSUFFICIENT_RESOURCES;
  1890				goto err_out;
  1891			}
  1892	
  1893			status = deassemble_neg_contexts(conn, req,
  1894							 get_rfc1002_len(work->request_buf));
  1895			if (status != STATUS_SUCCESS) {
  1896				pr_err("deassemble_neg_contexts error(0x%x)\n",
  1897				       status);
  1898				rsp->hdr.Status = status;
  1899				rc = -EINVAL;
  1900				kfree(conn->preauth_info);
  1901				conn->preauth_info = NULL;
  1902				goto err_out;
  1903			}
  1904			if (!conn->cipher_type)
  1905				conn->rdma_transform_ids &=
  1906					~BIT(SMB2_RDMA_TRANSFORM_ENCRYPTION);
  1907			ksmbd_debug(RDMA,
  1908				    "RDMA transform negotiation: transport=%s context=%s encryption=%s cipher=0x%04x\n",
  1909				    conn->transport->ops->rdma_read ? "rdma" : "tcp",
  1910				    conn->rdma_transform_negotiated ? "present" : "absent",
> 1911				    conn->rdma_transform_ids &
  1912				    BIT(SMB2_RDMA_TRANSFORM_ENCRYPTION) ? "enabled" : "disabled",
  1913				    le16_to_cpu(conn->cipher_type));
  1914	
  1915			rc = init_smb3_11_server(conn);
  1916			if (rc < 0) {
  1917				rsp->hdr.Status = STATUS_INVALID_PARAMETER;
  1918				kfree(conn->preauth_info);
  1919				conn->preauth_info = NULL;
  1920				goto err_out;
  1921			}
  1922	
  1923			ksmbd_gen_preauth_integrity_hash(conn,
  1924							 work->request_buf,
  1925							 conn->preauth_info->Preauth_HashValue);
  1926			rsp->NegotiateContextOffset =
  1927					cpu_to_le32(OFFSET_OF_NEG_CONTEXT);
  1928			neg_ctxt_len = assemble_neg_contexts(conn, rsp);
  1929			break;
  1930		case SMB302_PROT_ID:
  1931			init_smb3_02_server(conn);
  1932			break;
  1933		case SMB30_PROT_ID:
  1934			init_smb3_0_server(conn);
  1935			break;
  1936		case SMB21_PROT_ID:
  1937			init_smb2_1_server(conn);
  1938			break;
  1939		case SMB2X_PROT_ID:
  1940		case BAD_PROT_ID:
  1941		default:
  1942			ksmbd_debug(SMB, "Server dialect :0x%x not supported\n",
  1943				    conn->dialect);
  1944			rsp->hdr.Status = STATUS_NOT_SUPPORTED;
  1945			rc = -EINVAL;
  1946			goto err_out;
  1947		}
  1948		rsp->Capabilities = cpu_to_le32(conn->vals->req_capabilities);
  1949	
  1950		/* For stats */
  1951		conn->connection_type = conn->dialect;
  1952	
  1953		rsp->MaxTransactSize = cpu_to_le32(conn->vals->max_trans_size);
  1954		rsp->MaxReadSize = cpu_to_le32(conn->vals->max_read_size);
  1955		rsp->MaxWriteSize = cpu_to_le32(conn->vals->max_write_size);
  1956	
  1957		memcpy(conn->ClientGUID, req->ClientGUID,
  1958				SMB2_CLIENT_GUID_SIZE);
  1959		conn->cli_sec_mode = le16_to_cpu(req->SecurityMode);
  1960	
  1961		rsp->StructureSize = cpu_to_le16(65);
  1962		rsp->DialectRevision = cpu_to_le16(conn->dialect);
  1963		/* Not setting conn guid rsp->ServerGUID, as it
  1964		 * not used by client for identifying server
  1965		 */
  1966		memset(rsp->ServerGUID, 0, SMB2_CLIENT_GUID_SIZE);
  1967	
  1968		rsp->SystemTime = cpu_to_le64(ksmbd_systime());
  1969		rsp->ServerStartTime = 0;
  1970		ksmbd_debug(SMB, "negotiate context offset %d, count %d\n",
  1971			    le32_to_cpu(rsp->NegotiateContextOffset),
  1972			    le16_to_cpu(rsp->NegotiateContextCount));
  1973	
  1974		rsp->SecurityBufferOffset = cpu_to_le16(128);
  1975		rsp->SecurityBufferLength = cpu_to_le16(AUTH_GSS_LENGTH);
  1976		ksmbd_copy_gss_neg_header((char *)(&rsp->hdr) +
  1977					  le16_to_cpu(rsp->SecurityBufferOffset));
  1978	
  1979		rsp->SecurityMode = SMB2_NEGOTIATE_SIGNING_ENABLED_LE;
  1980		conn->use_spnego = true;
  1981	
  1982		if (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED_LE)
  1983			conn->sign = true;
  1984		if (server_conf.signing == KSMBD_CONFIG_OPT_MANDATORY) {
  1985			server_conf.enforced_signing = true;
  1986			rsp->SecurityMode |= SMB2_NEGOTIATE_SIGNING_REQUIRED_LE;
  1987			conn->sign = true;
  1988		}
  1989	
  1990		conn->srv_sec_mode = le16_to_cpu(rsp->SecurityMode);
  1991		ksmbd_conn_set_need_setup(conn);
  1992	
  1993	err_out:
  1994		if (rc && rsp->hdr.Status == STATUS_SUCCESS)
  1995			rsp->hdr.Status = STATUS_INSUFFICIENT_RESOURCES;
  1996	
  1997		if (!rc)
  1998			rc = ksmbd_iov_pin_rsp(work, rsp,
  1999					       sizeof(struct smb2_negotiate_rsp) +
  2000						AUTH_GSS_LENGTH + neg_ctxt_len);
  2001		if (rc < 0)
  2002			smb2_set_err_rsp(work);
  2003		return rc;
  2004	}
  2005	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
