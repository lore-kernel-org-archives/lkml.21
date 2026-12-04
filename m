Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420803;
	b=45kVLlfsbh72so75lPuXIPgAOxHBzZ3sQOrCEpraYSdOT30ZwtqaSQHEu4NfHbD2/f6j
	 OgKSxBAMgi3UL90z3x4EoCW7/EyyI5R/A9wmkXefRUXLhPx2O8KDzXp+bn6m63IjtPwAH
	 c9LQZx3a2DdtANX+Afj8CsF+wqL+8F9ssLoQR6QocGJUzYEESLqBjHrbP6ypagJ1CmubB
	 rX+/oE3zn/7HQ3HinTyomq8SxOvJKc8p6zrkvdHS6viq4ORf+gs7FqtmU9ZjBAnEWzwCT
	 LzS1DCYtdNjMhBUnCZjPBRwKazJtJUa7UHhStj20BeJKIbrAXHU6PhI0QR5HmUoZCsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=0KZ019SPS0FObR0AOIOKslyywNZIQL+icnvn7cVsRH4=;
	b=A9TmNksJtQX8PPR1wfQdgMfmCNSwFWQ1fb1OpaQ8b3Jh2zyBRARv+QbqprCB09FQAPUe
	 dTcarX0KOrERw4z/UaL6cUYpvAxfxcy8AVtWSs201Dx3Sl913nU0LR6SI7LiL9J0DL1Wp
	 LuelgR7CqeXcjyutG1QU6XNRBpxd4mpM1zl810xbHKJ2Gcd8n2puFjGfLZyiGP08syxgl
	 3V8UJAKnHvHFR8QS7KMIfnTg0d9r4przAsKYrIC4KeXhpFBCPMZ0dgqdF1war51Ka2HFM
	 aiNzF7Lz5boWYwQqHQdxdFuk+LQS4CeMrO4Eh+p5GNSKct2wWoXp1jPiF6Wco28sqNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KwyinOAO;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73D10606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 21:46:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73D10606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KwyinOAO
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so4595ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 13:46:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796420803; x=1797025603; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0KZ019SPS0FObR0AOIOKslyywNZIQL+icnvn7cVsRH4=;
        b=KwyinOAOo9zdrEjjjeRp4WymjWEDpG0gWRx+l7Vio9Z1V6IOb18o3sPBb6U6P+4/HZ
         aLs6zvh0thjLsHzIlds1+KSnMJ2GeO9o4EGu/8enecmIeFqF4gC7W1hiuAdK2X+ComCm
         pIuf0kkid96Tn0r0dE3vCZyC1fCfIaKqAjiRq4EgivBF10WSVzu76ijqyEm5CZoJ91iB
         7uAUNiGgitTKneunRxO8emwC4WYeZa1VwHj1olEY8pvaH05mjAWOoB60A83yAHrPKmqa
         Rdlv4Q9wE/hr9pv9nYOXrSX+jlOKa0NwdJrGK1zkWGWN4sTDPelVDD3UjfyAHS1nwdIo
         UiRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796420803; x=1797025603;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0KZ019SPS0FObR0AOIOKslyywNZIQL+icnvn7cVsRH4=;
        b=Uq5qdkZyS3P3sL1NuNlSZnN/t4I+j3Ggmpaaww1348+Z4usvj/iaJCSs7XHSlbxr61
         RbuDE3/IUuLgONx6NNDPFNiyogXZ9FVXIC3PqEtiMf5Dr8axxFIkCCWYvJhGe0KsH3zp
         X6GW7xSjLPiq4Ps73G3MkpTz+K5avflcNIVi9KmOBt/5HJwU+c+f2VKcf6EqfViuxOyI
         Zr5ooYxBj00OgFTajn5h1UW4qsbdgiErzGDt0w1AcUi+2BkxXlg57oxVF5c+7jUUXJn/
         GgAsPIkLlQyUJ6qeCTOWbBVWfNsY2qxW/a7/3atSzp56HngdIxHwRcs9QB8pTYIB5r43
         EAkg==
X-Forwarded-Encrypted: i=1; AL+hErFFi922QdSLmIEpoP4PeqZqhkG7oPYFWJM+Jw+hPNjLPUcxK6+AsFaPj1tUTVb/5Sn/yutBTvk04eBPb0w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgwAGFLr6Y6Rw5R2MAq/h5/85BEOzqMUNoEEicoqU7wr2PRHk4
	kY7MPyZzdW5PWazCXaqfRajM8GbXw/B8qUTWoC4OB/eKlDxqVWFXhbtF7HpKHhlKvg==
X-Gm-Gg: AZFdTZf2wPyZCB0bUB8tCMsIgcgE/i0WNpSBFP0E+k52cxEGxad6SXxBJ6bBX31C3Tp
	vGxP+p7+70dmR6QAg4NIWDOzFg7sJzY6URKMayNj7bQXk2aGE9oEurZ5nXZnR7lHUcpEdLn1e7V
	84N5C1OzZYmIzXi4jPjDZBzJH0ayzpAcc7IyCL/wDJgYbo4HxQhUUZq/3gfz/CxHRqsqIjij/Gk
	yA/eeh9ozc2lCZCw8JvQGyscKkpWcnSbQahmikO6nPLqDkYEMp+8NsFp2A2MUvIrHpdj0HJfA4s
	V74edHTscQZV5JSNH6Y6fp0SfwilgMF7ZvJpPl35AkA90oJqxWnVF0qoLhzYSIFsvUGJdjCIiu1
	fDpsMdXV9hTBlpipdZiOprjaXS3gH+Qqn/bGlQiU5bRLz1sHXVCrm140ORk0Iy7MCDzSwg5OUxz
	nxBubdXieJ7hdg6f3NjvXF1qKxW1g4NfJPmZXE281oq1hOazknkFstnOp57aIIHG8BPkWd0YBwE
	98rLKQEJi6cUL1/Nr89XUAatZ3OccKtFBxuvd42/cGCPNrlODGeA3SOdbUdy27wt72NnW36oKwr
	VKkd/tskQu0o1KIKh58L3WOKIdmun5XiqsPuRFkmk90W8WktL0ElWN8iXKd/TtxoYlFsL4F9MK0
	Rn6qexFllT9ZChqcPXmyO
X-Received: by 2002:a17:902:ef46:b0:2f1:b890:506e with SMTP id d9443c01a7336-2f1f4d282ccmr222345ad.21.1796420802098;
        Fri, 04 Dec 2026 13:46:42 -0800 (PST)
Received: from google.com (25.75.145.34.bc.googleusercontent.com. [34.145.75.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78f9d99sm18602395ad.16.2026.12.04.13.46.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 13:46:39 -0800 (PST)
Date: Fri, 4 Dec 2026 21:46:35 +0000
From: Samiullah Khawaja <skhawaja@google.com>
To: Baolu Lu <baolu.lu@linux.intel.com>
Cc: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
	Jason Gunthorpe <jgg@ziepe.ca>, David Woodhouse <dwmw2@infradead.org>, 
	YiFei Zhu <zhuyifei@google.com>, Robin Murphy <robin.murphy@arm.com>, 
	Kevin Tian <kevin.tian@intel.com>, Alex Williamson <alex@shazbot.org>, 
	Shuah Khan <shuah@kernel.org>, iommu@lists.linux.dev, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, Pratyush Yadav <pratyush@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, David Matlack <dmatlack@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Pranjal Shrivastava <praan@google.com>, 
	Vipin Sharma <vipinsh@google.com>, Ankit Soni <Ankit.Soni@amd.com>, 
	Nicolin Chen <nicolinc@nvidia.com>, John Starks <dev@jstarks.net>
Subject: Re: [PATCH v8 16/18] iommufd: Persist iommu hardware pagetables for
 live update
Message-ID: <axMw8xFrRJwLH3fE@google.com>
References: <20261123044949.3610702-1-skhawaja@google.com>
 <20261123044949.3610702-17-skhawaja@google.com>
 <13a27f99-5ac4-4e46-9d40-944800125f4f@linux.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <13a27f99-5ac4-4e46-9d40-944800125f4f@linux.intel.com>

On Fri, Dec 04, 2026 at 09:47:52PM +0800, Baolu Lu wrote:
>On 11/23/2026 12:49 PM, Samiullah Khawaja wrote:
>>From: YiFei Zhu <zhuyifei@google.com>
>>
>>Register iommufd with the LUO framework and implement the preserve and
>>unpreserve ops to save marked HWPTs.
>>
>>To make sure mappings do not change during preserved state, add a
>>liveupdate_immutable flag to IOAS. When an HWPT is preserved, its IOAS
>
>The "liveupdate_immutable flag" is out of date. The code uses
>iopt->num_preserved_domains instead. Please update it.

I will update this in next revision.
>
>>is marked immutable and any map/unmap attempts will fail with -EBUSY.
>>This is synchronized using the domains_rwsem to prevent races with
>>concurrent mapping operations.
>>
>>The preserve callback iterates over the marked HWPTs, verifies that the
>>backing memory pages are preserved, and calls iommu_preserve_domain() to
>>preserve the associated IOMMU domain.
>>
>>Signed-off-by: YiFei Zhu <zhuyifei@google.com>
>>Signed-off-by: Samiullah Khawaja <skhawaja@google.com>
>>---
>>  MAINTAINERS                             |   1 +
>>  drivers/iommu/iommufd/io_pagetable.c    |  24 ++
>>  drivers/iommu/iommufd/iommufd_private.h |  16 ++
>>  drivers/iommu/iommufd/liveupdate.c      | 344 ++++++++++++++++++++++++
>>  drivers/iommu/iommufd/main.c            |  10 +-
>>  include/linux/kho/abi/iommufd.h         |  56 ++++
>>  6 files changed, 450 insertions(+), 1 deletion(-)
>>  create mode 100644 include/linux/kho/abi/iommufd.h
>>
>
>[...]
>
>>diff --git a/drivers/iommu/iommufd/io_pagetable.c b/drivers/iommu/iommufd/io_pagetable.c
>>index 5ac736cf5bb5..01d0613ad617 100644
>>--- a/drivers/iommu/iommufd/io_pagetable.c
>>+++ b/drivers/iommu/iommufd/io_pagetable.c
>>@@ -30,6 +30,19 @@ struct iopt_pages_list {
>>  	unsigned long length;
>>  };
>>+static inline bool iopt_liveupdate_immutable(const struct io_pagetable *iopt)
>>+{
>>+	bool immutable = false;
>>+
>>+	lockdep_assert_held(&iopt->domains_rwsem);
>>+
>>+#ifdef CONFIG_IOMMU_LIVEUPDATE
>>+	/* iopt becomes immutable once liveupdate preservation starts */
>>+	immutable = iopt->num_preserved_domains;
>>+#endif
>>+	return immutable;
>>+}
>
>Nit: drop the "inline" in a .c file.

Will update this.
>
>>+
>>  struct iopt_area *iopt_area_contig_init(struct iopt_area_contig_iter *iter,
>>  					struct io_pagetable *iopt,
>>  					unsigned long iova,
>>@@ -384,6 +397,11 @@ int iopt_map_pages(struct io_pagetable *iopt, struct list_head *pages_list,
>>  		return rc;
>>  	down_read(&iopt->domains_rwsem);
>>+	if (iopt_liveupdate_immutable(iopt)) {
>>+		rc = -EBUSY;
>>+		goto out_unlock_domains;
>>+	}
>>+
>>  	rc = iopt_fill_domains_pages(pages_list);
>>  	if (rc)
>>  		goto out_unlock_domains;
>>@@ -758,6 +776,12 @@ static int iopt_unmap_iova_range(struct io_pagetable *iopt, unsigned long start,
>>  again:
>>  	down_read(&iopt->domains_rwsem);
>>  	down_write(&iopt->iova_rwsem);
>>+
>>+	if (iopt_liveupdate_immutable(iopt)) {
>>+		rc = -EBUSY;
>>+		goto out_unlock_iova;
>>+	}
>>+
>>  	while ((area = iopt_area_iter_first(iopt, start, last))) {
>>  		unsigned long area_last = iopt_area_last_iova(area);
>>  		unsigned long area_first = iopt_area_iova(area);
>
>[...]
>
>>diff --git a/drivers/iommu/iommufd/liveupdate.c b/drivers/iommu/iommufd/liveupdate.c
>>index 9d73917157cd..21a6efafb960 100644
>>--- a/drivers/iommu/iommufd/liveupdate.c
>>+++ b/drivers/iommu/iommufd/liveupdate.c
>>@@ -9,9 +9,28 @@
>>  #include <linux/file.h>
>>  #include <linux/iommufd.h>
>>+#include <linux/kexec_handover.h>
>>+#include <linux/kho/abi/iommufd.h>
>>  #include <linux/liveupdate.h>
>>+#include <linux/iommu-liveupdate.h>
>>+#include <linux/mm.h>
>>+#include <linux/pci.h>
>
>Nit: keep the includes sorted. Also, nothing in this file seems to use
>linux/pci.h.

Agreed. Will update.
>
>>  #include "iommufd_private.h"
>>+#include "io_pagetable.h"
>>+
>>+static u32 iopt_inc_num_preserved_domains(struct io_pagetable *iopt)
>>+{
>>+	guard(rwsem_write)(&iopt->domains_rwsem);
>>+	return ++iopt->num_preserved_domains;
>>+}
>>+
>>+static void iopt_dec_num_preserved_domains(struct io_pagetable *iopt)
>>+{
>>+	guard(rwsem_write)(&iopt->domains_rwsem);
>>+	if (!WARN_ON(!iopt->num_preserved_domains))
>>+		iopt->num_preserved_domains--;
>>+}
>>  int iommufd_hwpt_liveupdate_mark_preserve(struct iommufd_ucmd *ucmd)
>>  {
>>@@ -40,6 +59,12 @@ int iommufd_hwpt_liveupdate_mark_preserve(struct iommufd_ucmd *ucmd)
>>  		goto out_unlock;
>>  	}
>>+	/* The token of a preserved HWPT can't change. */
>>+	if (hwpt->liveupdate_preserved) {
>>+		rc = -EBUSY;
>>+		goto out_unlock;
>>+	}
>>+
>>  	xa_for_each_marked(&ictx->objects, index, obj, IOMMUFD_OBJ_LIVEUPDATE_MARK) {
>>  		struct iommufd_hwpt_paging *hwpt_marked;
>>@@ -73,3 +98,322 @@ int iommufd_hwpt_liveupdate_mark_preserve(struct iommufd_ucmd *ucmd)
>>  	iommufd_put_object(ictx, &hwpt->common.obj);
>>  	return rc;
>>  }
>>+
>>+static int iopt_area_validate_file_pages(struct iopt_area *area)
>>+{
>>+	unsigned long last_index = iopt_area_last_index(area);
>>+	unsigned long index = iopt_area_index(area);
>>+	unsigned int page_offset = area->page_offset;
>>+	struct iopt_pages *pages = area->pages;
>>+	unsigned long iova = iopt_area_iova(area);
>>+
>>+	guard(mutex)(&pages->mutex);
>>+	if (WARN_ON(!area->storage_domain))
>>+		return -EINVAL;
>>+
>>+	/*
>>+	 * Walk the domain one page at a time instead of jumping ahead by the
>>+	 * folio size. When filling a domain, iommufd reuses pages that are
>>+	 * already pinned (by an access or another domain), so if the memfd
>>+	 * was punched in between, an old page from a different folio can sit
>>+	 * in the middle of a folio range. batch_from_domain() walks the domain
>>+	 * the same way.
>>+	 */
>>+	while (index <= last_index) {
>>+		phys_addr_t phys = iommu_iova_to_phys(area->storage_domain, iova);
>>+		struct folio *folio;
>>+
>>+		if (!phys)
>>+			return -EINVAL;
>>+
>>+		folio = page_folio(pfn_to_page(PHYS_PFN(phys - page_offset)));
>>+		if (folio->mapping != pages->file->f_mapping)
>>+			return -EINVAL;
>>+
>>+		iova += PAGE_SIZE - page_offset;
>>+		page_offset = 0;
>>+		index++;
>>+	}
>>+
>>+	return 0;
>>+}
>>+
>>+static int iopt_validate_preserved_memory(struct io_pagetable *iopt,
>>+					  struct liveupdate_session *s)
>>+{
>>+	struct iopt_area *area;
>>+	int ret = 0;
>>+
>>+	down_read(&iopt->iova_rwsem);
>>+	for (area = iopt_area_iter_first(iopt, 0, ULONG_MAX); area;
>>+	     area = iopt_area_iter_next(area, 0, ULONG_MAX)) {
>>+		struct iopt_pages *pages = area->pages;
>>+
>>+		if (!pages)
>>+			continue;
>>+
>>+		/* Only allow file based mapping */
>>+		if (pages->type != IOPT_ADDRESS_FILE) {
>>+			ret = -EINVAL;
>>+			break;
>>+		}
>>+
>>+		/* Make sure that the file was preserved. */
>>+		ret = liveupdate_get_token_outgoing(s, pages->file, NULL);
>>+		if (ret)
>>+			break;
>>+
>>+		/*
>>+		 * Make sure the mapped pages are still associated with the
>>+		 * preserved memfd.
>>+		 */
>>+		ret = iopt_area_validate_file_pages(area);
>>+		if (ret)
>>+			break;
>>+	}
>>+	up_read(&iopt->iova_rwsem);
>>+
>>+	return ret;
>>+}
>>+
>>+static int iommufd_preserve_hwpt(struct iommufd_hwpt_paging *hwpt,
>>+				 struct iommufd_hwpt_ser *hwpt_ser,
>>+				 struct liveupdate_session *session)
>>+{
>>+	struct iommu_domain_ser *domain_ser;
>>+	int rc;
>>+
>>+	/*
>>+	 * Make IOAS immutable so the DMA mappings do not change while
>>+	 * the HWPT is preserved. Since one IOAS can have multiple
>>+	 * HWPTs, if an error occurs this call needs to make the IOAS
>>+	 * mutable again if it was the one that made it immutable.
>>+	 */
>>+	if (iopt_inc_num_preserved_domains(&hwpt->ioas->iopt) == 1) {
>>+		rc = iopt_validate_preserved_memory(&hwpt->ioas->iopt, session);
>>+		if (rc)
>>+			goto err;
>>+	}
>>+
>>+	hwpt_ser->size = sizeof(*hwpt_ser);
>>+	hwpt_ser->token = hwpt->liveupdate_token;
>>+
>>+	rc = iommu_preserve_domain(hwpt->common.domain, &domain_ser);
>>+	if (rc < 0)
>>+		goto err;
>>+
>>+	hwpt_ser->domain_ser_phys = virt_to_phys(domain_ser);
>>+	return 0;
>>+
>>+err:
>>+	iopt_dec_num_preserved_domains(&hwpt->ioas->iopt);
>>+	return rc;
>>+}
>>+
>>+static void _iommufd_unpreserve(struct iommufd_ctx *ictx,
>>+				struct iommufd_ser *ser)
>>+{
>>+	struct iommufd_hwpt_paging *hwpt;
>>+	struct iommufd_object *obj;
>>+	unsigned long index;
>>+
>>+	xa_lock(&ictx->objects);
>>+	xa_for_each_marked(&ictx->objects, index, obj, IOMMUFD_OBJ_LIVEUPDATE_MARK) {
>>+		if (obj->type != IOMMUFD_OBJ_HWPT_PAGING)
>>+			continue;
>>+
>>+		hwpt = to_hwpt_paging(container_of(obj, struct iommufd_hw_pagetable, obj));
>>+		if (!hwpt->liveupdate_preserved)
>>+			continue;
>>+
>>+		xa_unlock(&ictx->objects);
>>+
>>+		iommu_unpreserve_domain(hwpt->common.domain);
>>+		iopt_dec_num_preserved_domains(&hwpt->ioas->iopt);
>>+
>>+		hwpt->liveupdate_preserved = false;
>>+		iommufd_put_object(ictx, obj);
>>+
>>+		xa_lock(&ictx->objects);
>>+	}
>>+	xa_unlock(&ictx->objects);
>>+
>>+	kho_unpreserve_free(ser);
>>+}
>>+
>>+static int iommufd_liveupdate_preserve(struct liveupdate_file_op_args *args)
>>+{
>>+	struct iommufd_ctx *ictx;
>>+	struct iommufd_hwpt_paging *hwpt;
>>+	struct iommufd_ser *iommufd_ser;
>>+	struct iommufd_object *obj;
>>+	unsigned int num_hwpts;
>>+	unsigned long index;
>>+	unsigned int i;
>>+	void *mem;
>>+	int rc;
>>+
>>+	ictx = iommufd_ctx_from_file(args->file);
>>+	if (IS_ERR(ictx))
>>+		return PTR_ERR(ictx);
>>+
>>+	mutex_lock(&ictx->liveupdate_mutex);
>>+
>>+	/* Count the number of HWPTs to preserve */
>>+	num_hwpts = 0;
>>+	xa_lock(&ictx->objects);
>>+	xa_for_each_marked(&ictx->objects, index, obj, IOMMUFD_OBJ_LIVEUPDATE_MARK) {
>>+		if (obj->type != IOMMUFD_OBJ_HWPT_PAGING)
>>+			continue;
>>+
>>+		hwpt = to_hwpt_paging(container_of(obj, struct iommufd_hw_pagetable, obj));
>>+		if (!hwpt->common.domain) {
>>+			rc = -EINVAL;
>>+			xa_unlock(&ictx->objects);
>>+			goto out_unlock;
>>+		}
>>+		num_hwpts++;
>>+	}
>>+	xa_unlock(&ictx->objects);
>>+
>>+	mem = kho_alloc_preserve(struct_size(iommufd_ser,
>>+					     hwpt_array, num_hwpts));
>>+	if (IS_ERR(mem)) {
>>+		rc = PTR_ERR(mem);
>>+		goto out_unlock;
>>+	}
>>+
>>+	iommufd_ser = mem;
>>+	iommufd_ser->size = sizeof(*iommufd_ser);
>>+
>>+	/* Preserve HWPTs */
>>+	i = 0;
>>+	xa_lock(&ictx->objects);
>>+	xa_for_each_marked(&ictx->objects, index, obj, IOMMUFD_OBJ_LIVEUPDATE_MARK) {
>>+		if (obj->type != IOMMUFD_OBJ_HWPT_PAGING)
>>+			continue;
>>+
>>+		if (!iommufd_lock_obj(obj)) {
>>+			rc = -ENOENT;
>>+			xa_unlock(&ictx->objects);
>>+			goto out_unpreserve;
>>+		}
>
>iommufd_lock_obj() increments both users and wait_cnt, and this
>reference is held until unpreserve. Is the intent to keep the
>hwpt_paging object from being destroyed for as long as it stays
>preserved? If so, this conflicts with the comment in
>iommufd_object_remove():
>
>        /*
>         * The purpose of the wait_cnt is to ensure deterministic 
>destruction
>         * of objects used by external drivers and destroyed by this 
>function.
>         * Incrementing this wait_cnt should either be short lived, such as
>         * during ioctl execution, or be revoked and blocked during
>         * pre_destroy(), such as vdev holding the idev's refcount.
>         */
>        if (flags & REMOVE_WAIT) {
>                ret = iommufd_object_dec_wait(ictx, to_destroy);
>                if (ret) {
>                        /*
>                         * We have a bug. Put back the callers 
>reference and
>                         * defer cleaning this object until close.
>                         */
>                        refcount_dec(&to_destroy->users);
>                        return ret;
>                }
>                zerod_wait_cnt = true;
>        }
>
>Would holding a users reference alone be sufficient? Otherwise, need an
>update on the wait_cnt comment to describe this new usage.

Yes the hwpt_paging object needs to be kept alive until it stays
preserved. I will update this to inc/dec users directly instead of using
lock_obj() and put_object().
>
>>+
>>+		/*
>>+		 * HWPT is locked so it will not be destroyed. The xarray lock
>>+		 * can be released here before preserving the HWPT.
>>+		 */
>>+		xa_unlock(&ictx->objects);
>>+		hwpt = to_hwpt_paging(container_of(obj, struct iommufd_hw_pagetable, obj));
>>+		rc = iommufd_preserve_hwpt(hwpt, &iommufd_ser->hwpt_array[i++], args->session);
>>+		if (rc) {
>>+			iommufd_put_object(ictx, obj);
>>+			goto out_unpreserve;
>>+		}
>>+
>>+		/*
>>+		 * Mark the HWPT as successfully preserved. This is distinct
>>+		 * from IOMMUFD_OBJ_LIVEUPDATE_MARK, which only indicates the
>>+		 * userspace intent to preserve.
>>+		 */
>>+		hwpt->liveupdate_preserved = true;
>>+		xa_lock(&ictx->objects);
>>+	}
>>+	xa_unlock(&ictx->objects);
>>+
>>+	/* Store the actual number of HWPTs that are preserved */
>>+	iommufd_ser->num_hwpts = i;
>>+
>>+	args->serialized_data = virt_to_phys(iommufd_ser);
>>+	mutex_unlock(&ictx->liveupdate_mutex);
>>+	iommufd_ctx_put(ictx);
>>+	return 0;
>>+
>>+out_unpreserve:
>>+	_iommufd_unpreserve(ictx, iommufd_ser);
>>+out_unlock:
>>+	mutex_unlock(&ictx->liveupdate_mutex);
>>+	iommufd_ctx_put(ictx);
>>+	return rc;
>>+}
>>+
>>+static void iommufd_liveupdate_unpreserve(struct liveupdate_file_op_args *args)
>>+{
>>+	struct iommufd_ctx *ictx;
>>+
>>+	ictx = iommufd_ctx_from_file(args->file);
>>+	if (WARN_ON(IS_ERR(ictx)))
>>+		return;
>>+
>>+	mutex_lock(&ictx->liveupdate_mutex);
>>+	_iommufd_unpreserve(ictx, phys_to_virt(args->serialized_data));
>>+	mutex_unlock(&ictx->liveupdate_mutex);
>>+
>>+	iommufd_ctx_put(ictx);
>>+}
>>+
>

[snip]

>Thanks,
>baolu

Thanks,
Sami
