Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796979906;
	b=U20bvD7uv2boeLudIz+wQV1lrDFIxfmZpcDpj/YuHoJVA02Umowmam8JaGUzQIGECbFg
	 wcV3HVfCykP6q3wXq8KlvVXvrKA8QfzTW+pUf52tHo0WP3GFTMLQ/Z9oTqi128greF47Z
	 i8JUnL5z2yEzBJcywWb5S+GW/MmoNXV+8x9Fod9NGnSP66lqBEhAc9kfMTLRsQq5CGzo1
	 uewaA8vkiPJgAuJQIYSAgcCG4SADJrQX5VAVEMgF428pi5IKiuKr1indintp/db5MnQcM
	 lDp54OU5mED8z6EHgoAxNSM1OFi2/ltRI8ZLRPJUC1C1O1ZOPb+VeDGLgxjytsMHnNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=uF1itCAYwKQEI9XABvb6Cjns8P8JkPSI/nLzykZiT9M=;
	b=tvtRDkSXjz/DjcjW1pfZOC3RZUo674Cr1KXQf1RO6n4I40rqMfrjJ4OXhzKKPDz23YUl
	 CUUeYC4ISNLDu7QufupusvCS5p14NHflnaiVy6oXQjHQvKLHGCVArIa9A80mIUYZfYvhg
	 6eo6VgaTDOX3THOvUObxyxpaQ0uNPYZ9VijHe7lss+n5lbneblB22b2AaOjOrtup0e+KP
	 wEJM/ZnQ1BwBkWg0xiAiLioy6hoS2ZhJxZao7FtU7g+gH85HVuIsHu6i/SSbhpzBgrGqU
	 m1tKUPmpf09aC7LMsDDO+YUC86Kn57oPnkGP+HMmnFYEnB1o/nRgafepnVqszhS3iUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=kxCcAgwP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5889E606A33F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5889E606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=kxCcAgwP
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b8786bb305so816796a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:05:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796979904; cv=none;
        d=google.com; s=arc-20260327;
        b=ecp3Kq7X1f027oxtgldDy9J9sGzIhhrKbFHM3YDWcOUJtGLatEFvDDiBsrPLIG9YB+
         61lYUQgrTcIVspQ80HkbXuZxXdB+tPb9biNj9wb0zieqslxV4klvZNbfmQNGQ32idD1A
         gH89hlzJ0RG5oZJ19gAtl3bgMrDiKooEX/XEyzuVynZ8/h4VjQ0v7wMY6sR36OFVZV2y
         jYWTtC4AJEf4KQQmdspZtCnwOyPrGMj5AB9afDlvyuNhnptFzly9zOs/Nl4X2fJgwtlP
         S4920xnGNbyiuGbh38McZhTsso0z1nYV+IuL57HySttUU0KTNl8kmsv14XHfcuonobtj
         WVZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=uF1itCAYwKQEI9XABvb6Cjns8P8JkPSI/nLzykZiT9M=;
        fh=JZawskeQ00M0kVB2Kqov5rmaSS9hM18hKCG1zwxovq0=;
        b=a3zJz0h2is0eBSUMtjlnhCLgkBQfxYHet2dlTM1FaxmEcMAnHSxfRGSQhqOUKRzdjN
         kg+SlhXF/FyIZQX3C5PX7NkWKXaIiS/PsDa7+GDDN77U51IZ9fCaIwoT6VjY06Bhn63J
         2a8c/iyvIY2O2e1bZHjnyaTFl+jPZf080zxSo4HMqnAmSqfF2gbBG1HGUKfK1iqN83BD
         LKmTfgOHZjWblkgt8SK4w7gA8uS/yIkXIbGRPwv2V4TboQ2S20OKjVOXpe0jtR/uZWNA
         nOCXmfchsybauvvUSI1q0TriwZXGYeJoMey2JcNr/QunbRV0W1X+k+FwTwHA14qxcZOQ
         Ep8A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796979904; x=1797584704; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uF1itCAYwKQEI9XABvb6Cjns8P8JkPSI/nLzykZiT9M=;
        b=kxCcAgwPRLSldjQdOnAyBre1fUugouahqX2LgKwqIDA2kFLJEA+JyFdCJXNwcKGmzX
         SYhEHXxopXKjemC9HYUM7zZZeVWHltNU7IguH+A+yOOX5L47BO0lnvbq3KGqOirUImv4
         VyXzZkYq0xhFIWdwEkabBbYyByiWIEA2S9tPG2rPZSdLtvBuCsR28IAyTMHrk8rFvLU4
         rryNbq1cz/PXpzFxb9gUj/hUGvEf/7Uonh2yLXRPuttG0dZ3MOBg9Al1wdcX8tSqrYBC
         e2+p2oMb6+raH+n9Es7F42AWtMZyHx/yB33VVfN4Nnwrof35GPwuQjwnGEXXELZeq/LG
         +AKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979904; x=1797584704;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uF1itCAYwKQEI9XABvb6Cjns8P8JkPSI/nLzykZiT9M=;
        b=RLsXihWWeo5w2z3L3B8G5lOsdcqaeA21Q10xbmxa59rkcNi0ewyyoPWCi3TrmfLV6L
         f/KumPbWytIiL1+M5Xbezc/lqsF1mK72v/OuMN3k43miGpVdwNHdr+hACggtPK0i05e/
         dmuwuH5Bab+Yj7VLDEMxQy9i2ocGdDOBC2ujipRJHLeXb9dV2GFxgvx5fRWhdvrU4Pzx
         5sPLe6RUD2VKfLvJQIxTrQ591D0MtkWUuk3+IkbNkPntIq+Og4GgHVVx682Zt812wA9E
         XHej49DzhORWOSUXBVPsxcIjqoX/vcrWdKKoiaP9sD7WnE1LG4cRXd0Ss7qRDZ1LzGdF
         2pUA==
X-Forwarded-Encrypted: i=1; AL+hErGMwvcQE0D9J17xDrPZ8L3aiMpusZZOGOtfpPX/Blc7exSb03SytRgE11a4bMvbUH5hFRjM33dlAbOlf3E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwEwMmv3k9onmPYO3Ci1TCmeEIOiBgJNWBIMvobMX/OdEG9/iU
	0cl3lQV8yScUa5FuL+50ULcy8suYpMxid5jiTxTo1VKuv/5QW671FRdVoJSi3278xorQiaOz3ss
	yDnWvirGir1KwlQ2kxj6eUTUIklhsX1dwHYltoGN+YQ==
X-Gm-Gg: AZFdTZfEJVeJT/BiqlwkdtYLExeHB6K2fxDufNU8IC6K4t3Vd0LpBFPwCNu+cjYmdxG
	+GdUxBn0kbeLgiun9JcJ4/eIdSIL9BqVVpDquPqotIwolBqzbs2vlhKYwBkJJlJHF4M4ExdENcd
	JyIK/t3SVTJvhvGXuiKB4+RxZ7iHmzfDGIA3xmFLerc0rQ/7RX14Z7Rut7Vs34p5WchuHCjdmWI
	WlfKLyMkCLUNwj40UhiP901xhTiP0h+yF5iVGQkydm7JigCOpVGBOAksmX1aNT8le2YFLMMfxpB
	/5UR/+5JUegXHV+L+bGf1fbctIRXOFM9/tbiExm0K2PoVsTolkPpvNsubt7HMIt9JTur2qg/XRe
	eu7GPJJ+7jrqamkZ1J3T4sFsXh8y95I6DVzUfNkWZRrV6Nj9sDX5fv/0E8+mdKwOnEH2La8fKLN
	dF2oOsfv3NEr9mHjtU8XqU7kbj/oc=
X-Received: by 2002:a05:6402:1f4f:b0:6b8:8146:a115 with SMTP id
 4fb4d7f45d1cf-6c168f55625mr1199296a12.2.1796979903628; Fri, 11 Dec 2026
 01:05:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210134637.2780469-1-max.kellermann@ionos.com> <20261210134637.2780469-2-max.kellermann@ionos.com>
In-Reply-To: <20261210134637.2780469-2-max.kellermann@ionos.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Fri, 11 Dec 2026 10:04:52 +0100
X-Gm-Features: Aa3M54rs2_MKagKt0KM4OjxA7aZpn1fnJ06n9_zTG71kcp_JLdTCTD7LoGNVH4I
Message-ID: <CAOJNxRLfeyhTgjYXpM8xDhDupO5uFQ6P8AaFeJdLY+acQ35YnA@mail.gmail.com>
Subject: Re: [PATCH 2/2] ceph: look up split inodes before taking snap_rwsem
To: Max Kellermann <max.kellermann@ionos.com>
Cc: idryomov@gmail.com, amarkuze@redhat.com, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Max,

On Thu, Dec 10, 2026 at 02:46:37PM +0100, Max Kellermann wrote:
> ceph_handle_snap() looks up the inodes listed in a realm split while
> holding snap_rwsem for writing, and ceph_find_inode() waits for I_NEW
> to clear.  If a split from one MDS names an inode that a reply from
> another MDS is instantiating, both workers deadlock:

Reproduced, and the patch fixes it.  I held the I_NEW inode of a lookup
reply from mds1 for 15 s before mutex_lock(&session->s_mutex) and let a
SPLIT from mds0 name that inode:

  without the patch: ceph_handle_snap() sits in wait_on_new_inode()
    under snap_rwsem, handle_reply() of mds1 in down_write(), hung task
    reports, the mount is dead;
  with the patch: ceph_handle_snap() waits outside the lock, the inode
    is moved to the split realm once I_NEW clears, the snapshot has the
    right content.

One problem that the patch introduces:

The lookup is now done before the lock, so an inode of the split list
that is instantiated between its lookup and down_write() is skipped and
stays in its old realm.  The window is not only the few instructions
before down_write(): the loop sleeps in wait_on_new_inode() for every
I_NEW entry.  With split_inos = { Y, X }, X held I_NEW for 15 s by a
reply from mds1 and Y instantiated by a reply from mds2 during that
time (nothing delayed in ceph_handle_snap() itself):

  will move ... X ... to split realm
  (nothing for Y)

The unpatched kernel moves an inode that shows up in the same place
(tested with a delay before down_write(), as it deadlocks on X).

Looking up the NULL entries once more under the lock, without waiting
for I_NEW, closes it.  With the change below Y is moved in the test
above, an inode that is still I_NEW at that point is skipped without
waiting (no deadlock), and your deadlock test and regular snapshots
still pass:

                for (i = 0; i < num_split_inos; i++) {
                        struct inode *inode = inodes[i];
                        struct ceph_inode_info *ci;

-                       if (!inode)
-                               continue;
+                       if (!inode) {
+                               struct ceph_vino vino = {
+                                       .ino = le64_to_cpu(split_inos[i]),
+                                       .snap = CEPH_NOSNAP,
+                               };
+                               bool isnew = false;
+
+                               if (!ceph_vino_is_reserved(vino))
+                                       inode = ilookup5_nowait(sb,
+                                                       (unsigned long)vino.ino,
+                                                       ceph_ino_compare, &vino,
+                                                       &isnew);
+                               inodes[i] = inode;
+                               if (!inode || isnew)
+                                       continue;
+                       }
                        ci = ceph_inode(inode);

Also, when kvzalloc_objs() fails (simulated here) the SPLIT is dropped
and nothing is logged: mksnap succeeds and a later write to an open
file shows up in the snapshot.

Thanks
Xiubo
